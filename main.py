class RecursiveCalculator:
    def calculate(self, expression):
        expression = expression.replace(' ', '')
        return self._parse_expression(expression)

    def _parse_expression(self, expression):
        result, end = self._parse_term(expression, 0)
        return result

    def _parse_term(self, expression, start):
        result, pos = self._parse_factor(expression, start)

        while pos < len(expression):
            if expression[pos] == '+':
                operand, pos = self._parse_factor(expression, pos + 1)
                result += operand
            elif expression[pos] == '-':
                operand, pos = self._parse_factor(expression, pos + 1)
                result -= operand
            else:
                break
        return result, pos

    def _parse_factor(self, expression, start):
        result, pos = self._parse_primary(expression, start)

        while pos < len(expression):
            if expression[pos] == '*':
                operand, pos = self._parse_primary(expression, pos + 1)
                result *= operand
            elif expression[pos] == '/':
                operand, pos = self._parse_primary(expression, pos + 1)
                result /= operand
            else:
                break
        return result, pos

    def _parse_primary(self, expression, start):
        if expression[start] == '(':
            result, end = self._parse_term(expression, start + 1)
            if end < len(expression) and expression[end] == ')':
                return result, end + 1
            raise ValueError("Незакрытая скобка")

        end = start
        while end < len(expression) and (expression[end].isdigit() or expression[end] == '.'):
            end += 1

        if end > start:
            return float(expression[start:end]), end

        raise ValueError("Некорректное выражение")