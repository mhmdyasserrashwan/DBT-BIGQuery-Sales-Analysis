{% macro dynamic_partition( partition_column, interval) %}
    case 
        when DATE({{partition_column}})  >= DATE_SUB(current_date(),interval 3 {{interval}}) then 'Recent'
        else
            'Historical'
    end as partition_group
{% endmacro %}