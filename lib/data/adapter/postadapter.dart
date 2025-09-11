import 'package:hive/hive.dart';
import 'package:minisocialmediafeed/domain/entities/postentity.dart';

class PostAdapter extends TypeAdapter<Post> {
  @override
  final int typeId = 0;

  @override
  Post read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Post(
      id: fields[0] as int,
      userId: fields[1] as int,
      userName: fields[2] as String,
      userAvatar: fields[3] as String,
      title: fields[4] as String,
      body: fields[5] as String,
      date: fields[6] as DateTime,
      media: (fields[7] as List).cast<Media>(),
      likes: fields[8] as int,
      comments: fields[9] as int,
      isLiked: fields[10] as bool
    );
  }

  @override
  void write(BinaryWriter writer, Post obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.userId)
      ..writeByte(2)
      ..write(obj.userName)
      ..writeByte(3)
      ..write(obj.userAvatar)
      ..writeByte(4)
      ..write(obj.title)
      ..writeByte(5)
      ..write(obj.body)
      ..writeByte(6)
      ..write(obj.date)
      ..writeByte(7)
      ..write(obj.media)
      ..writeByte(8)
      ..write(obj.likes)
      ..writeByte(9)
      ..write(obj.comments)
      ..writeByte(10)
      ..write(obj.isLiked);

  }
}