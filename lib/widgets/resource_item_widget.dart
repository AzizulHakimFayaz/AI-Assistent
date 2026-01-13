import '../app_imports.dart';

class ResourceItemWidget extends StatelessWidget {
  final JijiResource resource;

  const ResourceItemWidget({super.key, required this.resource});

  @override
  Widget build(BuildContext context) {
    IconData iconData = Icons.article;
    Color iconColor = Colors.orange;
    String btnText = resource.type;
    Color btnColor = AppColors.teal;

    if (resource.subtext.contains("PowerPoint")) {
      iconData = Icons.slideshow;
      iconColor = AppColors.redAccent;
    } else if (resource.subtext.contains("YouTube")) {
      iconData = Icons.play_circle_fill;
      iconColor = AppColors.red;
    }

    if (btnText == "Watch") btnColor = AppColors.blue;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: InkWell(
        onTap: () {
          // Add inkwell tap for the whole row as well if desired
        },
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(iconData, color: iconColor),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    resource.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    resource.subtext,
                    style: const TextStyle(
                      color: AppColors.greyText,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("$btnText tapped")),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: btnColor.withOpacity(0.8),
                foregroundColor: AppColors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
                fixedSize: const Size(70, 32),
                elevation: 0,
              ),
              child: Text(btnText, style: const TextStyle(fontSize: 12)),
            ),
          ],
        ),
      ),
    );
  }
}
