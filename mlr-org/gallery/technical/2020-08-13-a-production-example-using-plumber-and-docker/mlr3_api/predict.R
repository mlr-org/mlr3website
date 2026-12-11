library(data.table)
library(mlr3)
library(mlr3pipelines)

learner = readRDS("model.rds")

#* @get /health
#* @serializer unboxedJSON
function() {
  list(status = "ok")
}

#* @post /predict
#* @parser json
function(req) {
  new_data = as.data.table(req$body)
  prediction = learner$predict_newdata(new_data)
  list(predictions = prediction$response)
}
