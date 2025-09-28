[gd_scene load_steps=3 format=3 uid="uid_friend"]

[node name="Friend" type="Node2D"]
script = ExtResource("res://scripts/friend.gd")

[node name="Sprite" type="Sprite2D" parent="."]
texture = ExtResource("res://assets/flame.png") # 👈 reemplaza con tu sprite real

[node name="Area2D" type="Area2D" parent="."]

[node name="CollisionShape2D" type="CollisionShape2D" parent="Area2D"]
shape = SubResource("CircleShape2D", 1)

[sub_resource type="CircleShape2D" id=1]
radius = 16.0
