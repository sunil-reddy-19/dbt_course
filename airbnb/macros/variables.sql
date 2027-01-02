{% macro learn_variable() %}

    {% set my_name = "Sunil Reddy" %}
    {{ log("Hello " ~ my_name,info=True) }}

    {{ log("hello dbt user: " ~ var("dbt_user"), info=True ) }} 
    
    
    

{% endmacro%}

-- dbt run-operation learn_variable --vars '{"dbt_user": "sunil_reddy"}'