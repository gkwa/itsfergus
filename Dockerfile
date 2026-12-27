FROM public.ecr.aws/lambda/python:3.15@sha256:cb07232b2c06ad9e488d0f14b1837fc4c86151e5d5b6f215c7c0eecfa58c4811

COPY requirements.txt ${LAMBDA_TASK_ROOT}
RUN pip install -r requirements.txt

COPY app.py ${LAMBDA_TASK_ROOT}

CMD [ "app.handler" ]
