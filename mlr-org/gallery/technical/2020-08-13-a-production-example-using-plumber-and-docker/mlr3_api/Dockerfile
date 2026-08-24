FROM rstudio/plumber

WORKDIR /app

RUN R -e 'pak::pak(c("mlr3", "mlr3pipelines"))'

COPY train.R ./
RUN Rscript train.R

COPY predict.R ./

EXPOSE 8000

CMD ["predict.R"]
