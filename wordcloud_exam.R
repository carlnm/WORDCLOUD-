setwd("C:/Users/Carl Michael Alano/Documents/r code")
install.packages(c("tm", "SnowballC", "wordcloud", "RColorBrewer"))
library(tm)
library(SnowballC)
library(wordcloud)
library(RColorBrewer)



text <- readLines("feedback.txt", encoding = "UTF-8", warn = FALSE)
text <- paste(text, collapse = " ")
corpus <- Corpus(VectorSource(text))#Converts the text into a corpus
corpus <- tm_map(corpus, content_transformer(tolower))#Lowercase
corpus <- tm_map(corpus, content_transformer(function(x) gsub("[^a-z ]", " ", x)))#remove punctuation
corpus <- tm_map(corpus, removeNumbers)#remove numbers
corpus <- tm_map(corpus, removeWords, stopwords("english"))#remove english stopwords
corpus <- tm_map(corpus, stripWhitespace)#removes whitespaces
corpus <- tm_map(corpus, stemDocument)#word stemming




tdm <- TermDocumentMatrix(corpus)
m <- as.matrix(tdm)
word_freqs <- sort(rowSums(m), decreasing = TRUE)
df <- data.frame(word = names(word_freqs), freq = word_freqs)
head(df, 10)


set.seed(1234)
wordcloud(words = df$word,
          freq = df$freq,
          min.freq = 2,
          max.words = 1000,
          random.order = FALSE,
          rot.per = 0.35,
          scale = c(4, 0.5),
          colors = brewer.pal(8, "Dark2"))





rare_words <- subset(df, freq == 1)
rare_words <- head(rare_words, 5)

set.seed(1234)
wordcloud(words = rare_words$word,
          freq = rare_words$freq,
          min.freq = 1,
          max.words = 5,
          random.order = FALSE,
          rot.per = 0.35,
          scale = c(4, 0.5),
          colors = brewer.pal(8, "Dark2"))






