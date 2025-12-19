1. .clipShape (쿠키 커터 🍪)
"모양대로 잘라내기"

역할: 뷰(이미지 등)를 원하는 모양(동그라미, 둥근 사각형 등)으로 잘라냅니다.

비유: 네모난 반죽(이미지) 위에 별 모양 쿠키 커터를 꾹 눌러서, 별 모양만 남기고 나머지는 버리는 것과 같습니다.

사용 전: 그냥 뾰족한 네모난 사진.

사용 후: 동글동글하거나 원형으로 잘린 예쁜 사진.

```Swift

Image("myPhoto")
    .clipShape(Circle()) // ✂️ 사진을 원형으로 싹둑!
```


.overlay (투명 스티커/덮개 ✨)

"위에 겹쳐 올리기"

역할: 원래 있는 뷰 바로 위에 새로운 뷰를 겹쳐서 올립니다. 크기는 원래 뷰와 똑같이 맞춰집니다.

비유: 사진 위에 투명한 유리판을 덮거나, 스티커를 붙이는 것입니다.

사용 예:

사진 테두리에 선 그리기 (사진 위에 선이 그려진 투명판을 덮음)

사진 구석에 'New' 뱃지 달기

영상 썸네일 위에 '▶️ 재생' 버튼 올리기

```Swift

Image("myPhoto")
    .overlay(
        Text("NEW") // 🏷️ 사진 위에 글자 스티커 붙이기
            .foregroundStyle(.white)
    )
```


overlay : 객체의 위에 표시
```Swift

.overlay(RoundedRectangle(cornerRadius: 8).stroke(colors.theme.secondColor))
Image(uiImage: uiImage)
    // ... (크기 설정)
    .clipShape(RoundedRectangle(cornerRadius: 8))
    .overlay(
        RoundedRectangle(cornerRadius: 8)
            // 색을 채우는데, 30%만 칠하기 (뒤에 비침)
            .fill(colors.theme.secondColor.opacity(0.3))
    )


```

```Swift
.background(RoundedRectangle(cornerRadius: 8).stroke(colors.theme.secondColor))
```
background : 객체의 뒤에 표시

```Swift
Image(uiImage: uiImage)
    // 1. 뒤에 배경색 깔기
    .background(colors.theme.secondColor)
    .clipShape(RoundedRectangle(cornerRadius: 8))
    // 2. 위에 테두리 그리기
    .overlay(
        RoundedRectangle(cornerRadius: 8)
            .stroke(colors.theme.mainColor, lineWidth: 1)
    )
```




