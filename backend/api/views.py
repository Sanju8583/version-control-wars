from rest_framework.decorators import api_view
from rest_framework.response import Response

@api_view(['GET'])
def hello(request):
    return Response({
        "meta": {"version": 1},
        "payload": {
            "user": {
                "message": "Hello from deep structure"
            }
        }
    })
