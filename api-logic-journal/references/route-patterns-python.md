# Python Route Patterns

Search patterns:

```text
@app.get
@app.post
@router.get
@router.post
@blueprint.route
add_url_rule
path(
re_path(
APIView
ViewSet
@action
```

Common frameworks:

- FastAPI
- Flask
- Django
- Django REST Framework
- Starlette
- Sanic

Trace pattern:

```text
Route/View -> Service/domain function -> ORM/repository/client -> serializer/response
```

Also inspect Pydantic models, serializers, dependencies, permissions, exception handlers, and Celery/background tasks.
