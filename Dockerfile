#containerize the go application that we have created
#this is the dockerfile that we will use to build the image
#and run the container

#start with base image
FROM golang:1.22.5 AS base

#set the working directory inside the container
WORKDIR /app

#copy the go.mod and go.sum file to the workig directory

COPY go.mod ./

#Download all the dependencies

RUN go mod download

#copy source code to the working dir

COPY . .

#build the application

RUN go build -o main

#####################################################

#reduce the image size uisng multi-stage build
#we will use the distroulus image

FROM gcr.io/distroless/base

#copy the binary from the previous stage 

COPY --from=base /app/main .

#COPy the static files from the previous stage

COPY --from=base /app/static ./static

#expoese port

EXPOSE 8080

#command to run the application

CMD ["./main"]