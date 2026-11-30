using System;
using System.Runtime.InteropServices;
using SharpShell.Attributes;
using SharpShell.SharpPreviewHandler;

namespace VTFPreviewHandler
{
    [ComVisible(true)]
    [COMServerAssociation(AssociationType.ClassOfExtension, ".vtf")]
    [DisplayName("VTF Preview Handler")]
    [PreviewHandler]
    [Guid("8A7B9C12-34D5-4E6F-89A0-1B2C3D4E5F6A")]
    public class VTFPreviewHandler : SharpPreviewHandler
    {
        protected override PreviewHandlerControl DoPreview()
        {
            var handler = new VTFPreviewControl();

            if (!string.IsNullOrEmpty(SelectedFilePath))
            {
                handler.LoadVTF(SelectedFilePath);
            }

            return handler;
        }
    }
}
