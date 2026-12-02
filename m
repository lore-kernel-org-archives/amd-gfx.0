Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1C5606A322
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 19:24:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jcZ5NGiW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02F8410E890;
	Wed,  2 Dec 2026 19:24:39 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010032.outbound.protection.outlook.com [52.101.201.32])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9F7310E890
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 19:24:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YYYARLb/QgCKaouLaagfEiz+4DxKlyRKMwDDJ/Dd9NZIKVJXBTgtQgzKKbkXFeS+15AZgBU6ybjX+MJy9+cJTXYkN9eDWDaLazSma6mBfP9We7oyi/Q8vFXp+//xq3KVwuzert5xeoA+1WZJhgLds8Gr/ze57109wjoJJZsddTumpl/9cp4XICeZNdjhGDEVRYPZK6Aq0WoXNyOACvA7oVkbazzqR6/rLIOGm+jO6WYvkD7+smsAs1cE2CsvSPSJ5FIKszoEvUfnyVfQPTniyOhEoOHkginqVX7O2XyxFJClS5/W3boX9WkpzFYWm9a0HCDMjwvbL7oaDU6XkqY0EA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EESJ+839zVMHu/Jkyv8NxF4UIcqRfP27l58A1Zm7hlY=;
 b=u6hREpabt5rfY90Q1+WKKs0Yyv9htTP8uuDyKuZUQRRXcNdG1zIhk2l3M6QuQ2uXqHRRKrGl1fI2H5aU1lYk6AclzFZfzYdCFC847qpF0sEGxkmlTax6FuyMtSjKznWr9jH4jPLRKZ22kKuMRgxhAFJEITBCm09k94rghVRxW3mlmZShgKr8BbFQOA5/iYBIeDB1JXO5HH4jz8KmSAI6ee0X2O/UrRmZjx01hYAoqtKCIwa+rZeeidLPNVA+QRuw7nYqMbqWIlvXqg9fIryuG9B/YpsGpaDjX8U073gb14w996sQPDo5/QhQUELtcUQDEtBr0uK/MErXyzMI+yTQgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EESJ+839zVMHu/Jkyv8NxF4UIcqRfP27l58A1Zm7hlY=;
 b=jcZ5NGiWu28mECjn0nmOnS9JQJBBsmMV5gcOAXf25Njs4a0XMjhBbgCSAThTp/586GokduJ+yYL+/AEm4pERzOivgSRZCMLaHKPjjrWC3VPKOAKeOzXTSBb68cR4MSfLT7hahlfmBQ/iQzd+M48f4V20Y/L2bN2549cn5dot03w=
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::7) by LV2PR12MB5966.namprd12.prod.outlook.com
 (2603:10b6:408:171::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 19:24:28 +0000
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74]) by CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 19:24:27 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "kernel-dev@igalia.com" <kernel-dev@igalia.com>, "Koenig, Christian"
 <Christian.Koenig@amd.com>, Alex Deucher <alexdeucher@gmail.com>, "Kuehling,
 Felix" <Felix.Kuehling@amd.com>
Subject: Re: [PATCH v4 7/7] drm/amdgpu: Add driver managed buffer copy
Thread-Topic: [PATCH v4 7/7] drm/amdgpu: Add driver managed buffer copy
Thread-Index: AQHdX8oW5d3vRRlISkmGvXNH7MZVGbdKZUML
Date: Wed, 2 Dec 2026 19:24:26 +0000
Message-ID: <CHAPR12MB999247EA21DB639E1977E57FBFEF4C2@CHAPR12MB999247.namprd12.prod.outlook.com>
References: <20261019130159.11739-1-tvrtko.ursulin@igalia.com>
 <20261019130159.11739-8-tvrtko.ursulin@igalia.com>
In-Reply-To: <20261019130159.11739-8-tvrtko.ursulin@igalia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-02T19:24:26.699Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=1;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CHAPR12MB999247:EE_|LV2PR12MB5966:EE_
x-ms-office365-filtering-correlation-id: 196d5924-2b08-4265-d2ed-08df50a9e153
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|38070700021|261026121527099003|56012099006|10067099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261102130727099003|261102123227099003|11063799006|261028144727099003|261009223327099003|261009221227099003|261009221727099003|261009223027099003|261009220027099003|22082099003|4143699003|18002099003;
x-microsoft-antispam-message-info: 0HhQZgUtYG9nZY41yxlfdMVSHQKX1rOiqjQcRpSKpwRtfHFlF2/cOg8Gmnb/qf7ccxq9V4qiXLlLut1pmjsTI2Aktwsel8BQ5dBjXopYSO6KLQzKgd3/IHFRMRp8j+hOPW+bRNmhGrjEEIy6R3KY7KaH/0egJz77I6HQexHSAtnzK7xm5x2f8xDB5Z+aGYq8tLyxEA1blosUvXEGpH79J5UcM9elz4cCEX5zuENR3CaR1ZmhwWuD3MjGT4fPnMUeZmWGFaw7HyTRl8N1znSXi1LhvHKF2jfqRnMQM8lXNBMXYo81DIrmih1/AvJDRXbyivNDyfgZ1CXryk86AkSVeMZU6bjDuDO+omhilXbcyuP9AN+2L5SUS38OYAcafU5jMkWphdk2tLH/JV6/tfcFz3H75qI4GHy1zpoo+HcLh0+v58zev5ChbXHS/UmrurmISD1YdHV3iREEgA6D8dON6zkC4e3QDAcxRepM0lsDHuf8v+15mpYHVhlCCH1wl39xhdR3+EyR/Y5G2i+SXh3PulGCaolEsahbj5qRRp8a9qTq+n5jiJEMduF39qSxG56oBpdGXUViFT8rhMdjXKACRYu9tLydT6HvJHEIzHCySGhnsNFl7UP528uRypDrCzbzgaQRXtCcq3zshOCArelehmNvdrr2wMvT1TVBFRMGoLsqOlyWVyUCaiiefxA/99sGIfpMNqy/rF1DgdRjumueSPr7Qm2N8Ofy7j0D7sHKEso=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CHAPR12MB999247.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(38070700021)(261026121527099003)(56012099006)(10067099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261102130727099003)(261102123227099003)(11063799006)(261028144727099003)(261009223327099003)(261009221227099003)(261009221727099003)(261009223027099003)(261009220027099003)(22082099003)(4143699003)(18002099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?uf0GZ+AtIcp+sKDcRYGFKL4QkS85Mk427HsWMIpNO0fyV/LFENCYC3LVgcxa?=
 =?us-ascii?Q?b3U0PoVLPCa95mMILAiqzfZrGQgwqpaKLSBsDent9OdvbnWJulCO6LmTnz+3?=
 =?us-ascii?Q?Trn7p9TPNpHv0jr+3XIlMPAWf1Ui5M5VlEWtMADkLTBfzAqPj3njHXHoJ1UR?=
 =?us-ascii?Q?WPH+0eTXs5x9TH7UBAot+ljlrp16YpCQx03m5kjgRprGqJXUDOOFh69y57VN?=
 =?us-ascii?Q?zW0L76/+AxRfv1Dl9OtuzQxlOWiD5n/D30yLTXO+lxi2l82D94GFA+c36y0d?=
 =?us-ascii?Q?3ts4idkW8SVjYy2WAzlU56dT5MIhzmWnQg5YmU6VhgXJQRdJSX2NU5mm0ATT?=
 =?us-ascii?Q?+8PIpsKUfhzOnUkbbBfLi7wghzk/N188xwlXR12YLrbMKIiSCWq5x6sWBNwh?=
 =?us-ascii?Q?lXcA1xSrryIfzEOgcuzDD8svX6CCTwVtEJTfVcD6zXDJvY7auhHjpkYCShz4?=
 =?us-ascii?Q?sV+j2l4WFTuH7CMyoHMvYyNntKjj8zhRF2YdqsDyWHOXCV9fndMkz8siawQs?=
 =?us-ascii?Q?fMp39d/s6k9+NGI8QrXwgvCRys/3e77r70vZaaxo+3UsIwXgymjIrPKiB2Qq?=
 =?us-ascii?Q?D4aAxyObQiPTcpVeq1BsQe6yN+APsq4LpwQtaTJqDaHe60ZEETBRWpTuvNin?=
 =?us-ascii?Q?xxWJihdKjW1ZiYFjlUjdBtLPTDPRu5plPc9c4p4ODFoUaudEH190Ym9wCRYB?=
 =?us-ascii?Q?TLUkgKLafW42meJFiRz5rRryKB2ar4UQCVZBZwg5uQC4dc1ZeOwCBe/buQ/m?=
 =?us-ascii?Q?2keJHJ+tPskU4+HxuMnvL6Gk4USsGpn1V8apH+7uBX9uuHN/Aoefc+tHZ2S4?=
 =?us-ascii?Q?p5fmp+vds3Wd+aefYEvT/FKBMtjQ8OhMiXHcJ6adGfodC+wOhTVYj/nFyKEU?=
 =?us-ascii?Q?IHukpsHlH4HZfWRsN1ZKIEeSWlESlkJgFO0NoVudU+5v87IM5l4HNoLNhJUh?=
 =?us-ascii?Q?VKGOJQMX42/yrhGZg/+bwfjOIYRrQ905iSxCbPfnej7UnJpf1a00N/ILUHrx?=
 =?us-ascii?Q?s6NN77/tdHTC60k7ISC2PKnMUxWTY0wB/dFccuj9J3MWORVmi507m8ifoAaw?=
 =?us-ascii?Q?sbH/JnhS203Ya9pDK6JmTHBKM4SBLUX9q6CiqFpeE6v5kqydcFLVVwJSjIys?=
 =?us-ascii?Q?82KTHzOHTwXl6Z4DD62nZ4nDbi9f+lgIbo/9CJOecUDwqOd5usI4J768u70T?=
 =?us-ascii?Q?6sY449/Q3u7AQ9uQQC82vX6WKZIN9FcY5zMBew99Ys9UO2JHR6plOv2RNjDJ?=
 =?us-ascii?Q?6zwlC6ukSrCnz5vn9ULouVOVKFEUlIgSXqZDCDC7Q8YYW/paQIpfbHLiIuB9?=
 =?us-ascii?Q?1AKu+Eb6byia0qBbPCb4jfL1aRdrb9KOsrNWpOt58rOYlDaWnRdi08KzTzHO?=
 =?us-ascii?Q?9wvgy4PvJV+B+NB7ew2K4tLrk5JvTNbkncI0C+hQ8IVYiniZtKi2NSsKliNV?=
 =?us-ascii?Q?QCOiwbW6Pb9ODoQZSwHBzZHd2U2TAbR8WgHNLJrSqCNSst1f0MEIhSg8jhUu?=
 =?us-ascii?Q?EMyuxqeN6c6fGrdOkB+Jhk+qweZSmDvhwkwSMPppmPaRCnTnXzd/r2RZbJPA?=
 =?us-ascii?Q?YCAsJjkI5SuVVoL9H8XnzhHvfFieCJ8cdm1mz5IyiS3peTDfyiIPX/jzhtdy?=
 =?us-ascii?Q?FlUdR8bQmbKKxO23dRGevUH5aEpcrQ0Pwcyw2Q4YxB5X1ZoaKUjYbVjzIFYV?=
 =?us-ascii?Q?4+WaIIxAbh8VU/yLYn8r0m4hRGaUaDAkUtghNLj2gDkP7wz4?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999247.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 196d5924-2b08-4265-d2ed-08df50a9e153
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 19:24:26.9887 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4+6CGlUUF4LrmBLj0ObAW4RuIbK+irVfoFpZ6dXaFuKWqd1IEheTCR7cn75MeSbG
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5966
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Looking over this, it all looks correct to me.

I would appreciate if Christian or Felix could weigh in on whether
this poses any security / abstraction issues exposing an interface
like this.

But I'll give it
Reviewed-by: David Francis <David.Francis@amd.com>

________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Monday, October 19, 2026 9:01 AM
To: amd-gfx@lists.freedesktop.org
Cc: kernel-dev@igalia.com; Francis, David; Koenig, Christian; Alex Deucher;=
 Kuehling, Felix; Tvrtko Ursulin
Subject: [PATCH v4 7/7] drm/amdgpu: Add driver managed buffer copy

Saving and restoring buffer object content poses a challenge for the
checkpoint and restore process for at least two reasons.

For example not all objects can be exported as dma-buf to enable copying
from a separate client context, neither can any objects be easily copied
from the same context since the injected CRIU code is unaware of the GPU
virtual memory free and allocated ranges.

Lets bypass both problems by simply exposing access to the already present
fast kernel copy via a new DRM_IOCTL_AMDGPU_GEM_COPY_BUFFER ioctl.

By giving the kernel simply the source and destination handles it is able
to copy them without the need for objects to be mapped, or shared with a
separate client.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c |   1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c | 125 ++++++++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h |   2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c |  14 +--
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h |   7 ++
 include/uapi/drm/amdgpu_drm.h           |  13 +++
 6 files changed, 155 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/=
amdgpu/amdgpu_drv.c
index 79d57659d748..c78e8c048c63 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -3141,6 +3141,7 @@ const struct drm_ioctl_desc amdgpu_ioctls_kms[] =3D {
        DRM_IOCTL_DEF_DRV(AMDGPU_PROC_OPTIONS, amdgpu_proc_options_ioctl, D=
RM_AUTH|DRM_RENDER_ALLOW),
        DRM_IOCTL_DEF_DRV(AMDGPU_UALINK_HANDLE, amdgpu_gem_ualink_handle_io=
ctl, DRM_AUTH|DRM_RENDER_ALLOW),
        DRM_IOCTL_DEF_DRV(AMDGPU_GEM_LIST_CONTEXTS, amdgpu_gem_list_context=
s_ioctl, DRM_AUTH|DRM_RENDER_ALLOW),
+       DRM_IOCTL_DEF_DRV(AMDGPU_GEM_COPY_BUFFER, amdgpu_gem_copy_buffer_io=
ctl, DRM_AUTH|DRM_RENDER_ALLOW),
 };

 static const struct drm_driver amdgpu_kms_driver =3D {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/amd/=
amdgpu/amdgpu_gem.c
index e3d3e205a4fa..7ad14bdfa292 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
@@ -30,6 +30,7 @@
 #include <linux/pagemap.h>
 #include <linux/pci.h>
 #include <linux/dma-buf.h>
+#include <linux/dma-fence-chain.h>
 #include <linux/dma-fence-unwrap.h>
 #include <linux/uaccess.h>
 #include <linux/pm_runtime.h>
@@ -1300,6 +1301,130 @@ int amdgpu_gem_list_handles_ioctl(struct drm_device=
 *dev, void *data,
        return ret;
 }

+/**
+ * amdgpu_gem_copy_buffer_ioctl - copy buffer object content
+ *
+ * @dev: drm device pointer
+ * @data: drm_amdgpu_gem_copy_buffer
+ * @filp: drm file pointer
+ *
+ * Returns:
+ * 0 for success, -errno for errors.
+ */
+int amdgpu_gem_copy_buffer_ioctl(struct drm_device *dev, void *data,
+                                struct drm_file *filp)
+{
+       struct amdgpu_copy_mem src_mem =3D {}, dst_mem =3D {};
+       struct drm_amdgpu_gem_copy_buffer *args =3D data;
+       struct amdgpu_device *adev =3D drm_to_adev(dev);
+       struct drm_gem_object *src_gobj, *dst_gobj;
+       struct amdgpu_bo *src_bo, *dst_bo;
+       struct dma_fence *fence =3D NULL;
+       struct dma_fence_chain *chain;
+       struct drm_syncobj *syncobj;
+       struct drm_exec exec;
+       unsigned int e;
+       u64 end;
+       int r;
+
+       if (args->mbz)
+               return -EINVAL;
+
+       if (!args->syncobj_handle || !args->timeline_point)
+               return -EINVAL;
+
+       src_gobj =3D drm_gem_object_lookup(filp, args->src_handle);
+       if (!src_gobj)
+               return -ENOENT;
+
+       dst_gobj =3D drm_gem_object_lookup(filp, args->dst_handle);
+       if (!dst_gobj) {
+               r =3D -ENOENT;
+               goto err_dst;
+       }
+
+       syncobj =3D drm_syncobj_find(filp, args->syncobj_handle);
+       if (!syncobj) {
+               r =3D -EINVAL;
+               goto err_syncobj;
+       }
+
+       chain =3D dma_fence_chain_alloc();
+       if (!chain) {
+               r =3D -ENOMEM;
+               goto err_chain;
+       }
+
+       src_bo =3D gem_to_amdgpu_bo(src_gobj);
+       dst_bo =3D gem_to_amdgpu_bo(dst_gobj);
+
+       if (check_add_overflow(args->src_offset, args->copy_size, &end) ||
+           end > amdgpu_bo_size(src_bo)) {
+               r =3D -E2BIG;
+               goto err_sizes;
+       }
+
+       if (check_add_overflow(args->dst_offset, args->copy_size, &end) ||
+           end > amdgpu_bo_size(dst_bo)) {
+               r =3D -E2BIG;
+               goto err_sizes;
+       }
+
+       drm_exec_init(&exec, DRM_EXEC_INTERRUPTIBLE_WAIT, 0);
+
+       drm_exec_until_all_locked(&exec) {
+               r =3D drm_exec_prepare_obj(&exec, &src_bo->tbo.base, 1);
+               drm_exec_retry_on_contention(&exec);
+               if (r)
+                       goto err_unlock;
+
+               r =3D drm_exec_prepare_obj(&exec, &dst_bo->tbo.base, 1);
+               drm_exec_retry_on_contention(&exec);
+               if (r)
+                       goto err_unlock;
+       }
+
+       src_mem.bo =3D &src_bo->tbo;
+       src_mem.mem =3D src_bo->tbo.resource;
+       src_mem.offset =3D args->src_offset;
+       dst_mem.bo =3D &dst_bo->tbo;
+       dst_mem.mem =3D dst_bo->tbo.resource;
+       dst_mem.offset =3D args->dst_offset;
+
+       e =3D atomic_inc_return(&adev->mman.next_move_entity) %
+                             adev->mman.num_move_entities;
+
+       r =3D amdgpu_ttm_copy_mem_to_mem(adev, &adev->mman.move_entities[e]=
,
+                                      &src_mem, &dst_mem,
+                                      args->copy_size,
+                                      amdgpu_bo_encrypted(src_bo),
+                                      dst_bo->tbo.base.resv, &fence);
+       if (r) {
+               goto err_unlock;
+       } else if (!fence) {
+               r =3D -ENXIO;
+               goto err_unlock;
+       }
+
+       dma_resv_add_fence(src_bo->tbo.base.resv, fence, DMA_RESV_USAGE_BOO=
KKEEP);
+       dma_resv_add_fence(dst_bo->tbo.base.resv, fence, DMA_RESV_USAGE_BOO=
KKEEP);
+       drm_syncobj_add_point(syncobj, chain, fence, args->timeline_point);
+       dma_fence_put(fence);
+
+err_unlock:
+       drm_exec_fini(&exec);
+err_sizes:
+       if (r)
+               dma_fence_chain_free(chain);
+err_chain:
+       drm_syncobj_put(syncobj);
+err_syncobj:
+       drm_gem_object_put(dst_gobj);
+err_dst:
+       drm_gem_object_put(src_gobj);
+       return r;
+}
+
 static unsigned int amdgpu_gem_align_pitch(struct amdgpu_device *adev,
                                           unsigned int width,
                                           unsigned int cpp,
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h b/drivers/gpu/drm/amd/=
amdgpu/amdgpu_gem.h
index 0e17d9fc665f..64529680fdad 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h
@@ -71,6 +71,8 @@ int amdgpu_gem_list_handles_ioctl(struct drm_device *dev,=
 void *data,
                                  struct drm_file *filp);
 int amdgpu_gem_list_contexts_ioctl(struct drm_device *dev, void *data,
                                   struct drm_file *filp);
+int amdgpu_gem_copy_buffer_ioctl(struct drm_device *dev, void *data,
+                                struct drm_file *filp);

 int amdgpu_gem_metadata_ioctl(struct drm_device *dev, void *data,
                                struct drm_file *filp);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/=
amdgpu/amdgpu_ttm.c
index c1b972258e93..0254a006e2f1 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -308,13 +308,13 @@ static int amdgpu_ttm_map_buffer(struct amdgpu_ttm_bu=
ffer_entity *entity,
  *
  */
 __attribute__((nonnull))
-static int amdgpu_ttm_copy_mem_to_mem(struct amdgpu_device *adev,
-                                     struct amdgpu_ttm_buffer_entity *enti=
ty,
-                                     const struct amdgpu_copy_mem *src,
-                                     const struct amdgpu_copy_mem *dst,
-                                     uint64_t size, bool tmz,
-                                     struct dma_resv *resv,
-                                     struct dma_fence **f)
+int amdgpu_ttm_copy_mem_to_mem(struct amdgpu_device *adev,
+                              struct amdgpu_ttm_buffer_entity *entity,
+                              const struct amdgpu_copy_mem *src,
+                              const struct amdgpu_copy_mem *dst,
+                              uint64_t size, bool tmz,
+                              struct dma_resv *resv,
+                              struct dma_fence **f)
 {
        struct amdgpu_res_cursor src_mm, dst_mm;
        struct dma_fence *fence =3D NULL;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h b/drivers/gpu/drm/amd/=
amdgpu/amdgpu_ttm.h
index 6967b5a06d20..0bdf28a00398 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
@@ -276,4 +276,11 @@ void amdgpu_ttm_mmio_remap_free_sgt(struct device *dev=
,
                                    enum dma_data_direction dir,
                                    struct sg_table *sgt);

+int amdgpu_ttm_copy_mem_to_mem(struct amdgpu_device *adev,
+                              struct amdgpu_ttm_buffer_entity *entity,
+                              const struct amdgpu_copy_mem *src,
+                              const struct amdgpu_copy_mem *dst,
+                              uint64_t size, bool tmz,
+                              struct dma_resv *resv,
+                              struct dma_fence **f);
 #endif
diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.h
index ac0e7811c389..8de748f37e2f 100644
--- a/include/uapi/drm/amdgpu_drm.h
+++ b/include/uapi/drm/amdgpu_drm.h
@@ -61,6 +61,7 @@ extern "C" {
 #define DRM_AMDGPU_PROC_OPTIONS                0x1A
 #define DRM_AMDGPU_UALINK_HANDLE       0x1B
 #define DRM_AMDGPU_GEM_LIST_CONTEXTS   0x1C
+#define DRM_AMDGPU_GEM_COPY_BUFFER     0x1D

 #define DRM_IOCTL_AMDGPU_GEM_CREATE    DRM_IOWR(DRM_COMMAND_BASE + DRM_AMD=
GPU_GEM_CREATE, union drm_amdgpu_gem_create)
 #define DRM_IOCTL_AMDGPU_GEM_MMAP      DRM_IOWR(DRM_COMMAND_BASE + DRM_AMD=
GPU_GEM_MMAP, union drm_amdgpu_gem_mmap)
@@ -85,6 +86,7 @@ extern "C" {
 #define DRM_IOCTL_AMDGPU_PROC_OPTIONS  DRM_IOWR(DRM_COMMAND_BASE + DRM_AMD=
GPU_PROC_OPTIONS, struct drm_amdgpu_proc_options)
 #define DRM_IOCTL_AMDGPU_UALINK_HANDLE DRM_IOWR(DRM_COMMAND_BASE + DRM_AMD=
GPU_UALINK_HANDLE, union drm_amdgpu_ualink_handle)
 #define DRM_IOCTL_AMDGPU_GEM_LIST_CONTEXTS DRM_IOWR(DRM_COMMAND_BASE + DRM=
_AMDGPU_GEM_LIST_CONTEXTS, struct drm_amdgpu_gem_list_contexts)
+#define DRM_IOCTL_AMDGPU_GEM_COPY_BUFFER DRM_IOWR(DRM_COMMAND_BASE + DRM_A=
MDGPU_GEM_COPY_BUFFER, struct drm_amdgpu_gem_copy_buffer)

 /**
  * DOC: memory domains
@@ -216,6 +218,17 @@ union drm_amdgpu_gem_create {
        struct drm_amdgpu_gem_create_out        out;
 };

+struct drm_amdgpu_gem_copy_buffer {
+       __u32   src_handle;
+       __u32   dst_handle;
+       __u64   src_offset;
+       __u64   dst_offset;
+       __u64   copy_size;
+       __u32   syncobj_handle;
+       __u32   mbz;
+       __u64   timeline_point;
+};
+
 /** Opcode to create new residency list.  */
 #define AMDGPU_BO_LIST_OP_CREATE       0
 /** Opcode to destroy previously created residency list */
--
2.56.0

