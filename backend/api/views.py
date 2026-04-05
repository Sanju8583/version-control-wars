from .utils import wrap_response
from rest_framework.decorators import api_view
from rest_framework.response import Response

@api_view(['GET'])
def hello(request):
    token = request.headers.get("Authorization")

    if token != "secret":
        return Response(wrap_response("Guest access"))

    return Response(wrap_response("Hello Secure World"))
    version = request.headers.get("X-API-VERSION", "1")

    if version == "2":
        return Response({"data": {"message": "Hello v2"}})

    return Response({"message": "Hello v1"})
