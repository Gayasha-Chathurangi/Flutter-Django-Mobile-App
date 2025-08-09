from rest_framework.response import Response
from rest_framework.decorators import api_view

@api_view(['POST'])
def calculate(request):
    num1 = request.data.get('num1')
    num2 = request.data.get('num2')
    operator = request.data.get('operator')  # fix: match frontend

    if num1 is None or num2 is None or operator is None:
        return Response({'error': 'Missing input'}, status=400)

    try:
        num1 = float(num1)
        num2 = float(num2)
    except ValueError:
        return Response({'error': 'Invalid numbers'}, status=400)

    if operator == '+':
        result = num1 + num2
    elif operator == '-':
        result = num1 - num2
    elif operator == '*':
        result = num1 * num2
    elif operator == '/':
        if num2 == 0:
            return Response({'error': 'Cannot divide by zero'}, status=400)
        result = num1 / num2
    else:
        return Response({'error': 'Invalid operator'}, status=400)

    return Response({'result': result})
