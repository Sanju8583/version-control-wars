from .utils import wrap_response
from rest_framework.decorators import api_view
from rest_framework.response import Response

@api_view(['GET'])
def hello(request):
    return Response(wrap_response("Hello structured world")))
        "meta": {"version": 1},
        "payload": {
            "user": {
                "message": "Hello from deep structure"
            }
        }
    })
