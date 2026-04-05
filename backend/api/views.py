from rest_framework.decorators import api_view
from rest_framework.response import Response

@api_view(['GET'])
def hello(request):
    token = request.headers.get("Authorization")

    if token != "secret":
        return Response({"error": "Unauthorized"}, status=403)

    return Response({"message": "Hello Secure World"})
