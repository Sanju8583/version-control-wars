from rest_framework.decorators import api_view
from rest_framework.response import Response

@api_view(['GET'])
def hello(request):
    token = request.headers.get("Authorization")

    if token != "secret":
        return Response({"message": "Guest access"})

    return Response({"message": "Hello Secure World"})
