#> assist:credit/get_profile

$data modify storage assist:credit args set value {profile:{},name:"",rotation:$(rotation)}
$data modify storage assist:credit args.profile set from storage assist:credit $(path)

data modify storage assist:credit args.name set from storage assist:credit args.profile.name

function assist:credit/summon_figure with storage assist:credit args
