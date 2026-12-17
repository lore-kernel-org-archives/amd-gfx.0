Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA52606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 04:57:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CdLgJk3H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 268C410E075;
	Thu, 17 Dec 2026 04:57:28 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012062.outbound.protection.outlook.com
 [40.93.195.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F207B10E620
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 04:57:21 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dDMNuH+V9v1i7czGmYy7+DnwWY/DpbHBtaNmSngK3MWCqrkZgqnqMbjxSrd15oUG+FPmVyK1miNTnwCGQy4oOBfreeZSmFUoZaFyD7n7E43gPuL90ZVN3JmL/XbxIgGML85ySeuqq3gUU+WGBpVunNe3r4N6O+ms2n4sKLHsN5naG2/n5Ou+D8TGa+hVxViy7rbwlYUmrLob0PcxmTydTG6vLKRsp9hgJLyts8lGmMsWGKx3kPLxt/RoprKjwaO6UMVozvbVhE47tLeDNOFDWAHD1XK+9Z4elrEuFtkHIt1X94lEY2MyrjI4crEqMhej8CiIeAUnnVYQTOkhln5RCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o/eGDzX67YyUQhm8g9KpcmuJdqWP0KUSvX74MajXz7E=;
 b=MxtrSifZhy+TX7vq6qjXvjYqshQHorV/eVeFyqPfmK4qt+BjPtXzU/pVjvJACN8A8RyoUWEXnVGPM+y/WQ9lGwVtXtz0VxsT/HJUN2mHpriPZIKhc0ROTivqq6Nk+mtLntWCREauwC+IYzYcNZ2himiSXiIHoUqHQ56FtBccpB6RjSQ8gFGaaWQyuU0wGynqJbU5QXPeDq9FmuOmFQvLg2LcE+xwR6YP3GDYST2No+SAl8dstbCW2q7ibv+dBWAN9rEDXQ3Wvlp9vBwC21AwqwezJiNdxhplADPWQc7F0UfUjZ4Ou1T8UYvuijk/+5LExQ7y/rOaeqEPRO83iHfCww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o/eGDzX67YyUQhm8g9KpcmuJdqWP0KUSvX74MajXz7E=;
 b=CdLgJk3HqEJIeJ6pf5ZWMBCCMH+dbx44UG2zkdlNV4euX8yjyoFm26mQMdo7aMEhvRFH6h5xnl4W06ccjJzmmX4kIqQVpi2pV5sPA+L0NG/pShq0bi3XHhwX05wkwnQ6IZ+uMmnStNI50vHJwi02j02Ql2GE99dv0biSAR3kNfY=
Received: from DS5PR12MB378793.namprd12.prod.outlook.com (2603:10b6:8:47d::23)
 by SJ0PR12MB6903.namprd12.prod.outlook.com (2603:10b6:a03:485::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 04:57:17 +0000
Received: from DS5PR12MB378793.namprd12.prod.outlook.com
 ([fe80::2c60:6a85:f9df:a873]) by DS5PR12MB378793.namprd12.prod.outlook.com
 ([fe80::2c60:6a85:f9df:a873%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 04:57:17 +0000
From: "Kamal, Asad" <Asad.Kamal@amd.com>
To: "Lazar, Lijo" <Lijo.Lazar@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: "Zhang, Hawking" <Hawking.Zhang@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Wang, Kevin" <Kevin.Wang@amd.com>
Subject: RE: [PATCH 1/2] drm/amd/pm: Use attribute group for pm sysfs
Thread-Topic: [PATCH 1/2] drm/amd/pm: Use attribute group for pm sysfs
Thread-Index: AQHdjUVVoHC/A81XpUeObb1/gxnNqLdgq4dw
Date: Thu, 17 Dec 2026 04:57:17 +0000
Message-ID: <DS5PR12MB3787933A08D1F588F861AB9ECD8E5D2@DS5PR12MB378793.namprd12.prod.outlook.com>
References: <20261216100705.1630992-1-lijo.lazar@amd.com>
In-Reply-To: <20261216100705.1630992-1-lijo.lazar@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-17T04:56:53.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS5PR12MB378793:EE_|SJ0PR12MB6903:EE_
x-ms-office365-filtering-correlation-id: 060a3707-63b7-4777-c528-08df5bfa39ad
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|18002099003|22082099003|38070700021|261022105027099003|10067099003|261102123227099003|261021121427099003|261028144727099003|261026121527099003|261021123027099003|261009223027099003|261009221227099003|261026140227099003|261022113327099003|261022075727099003|11063799006|56012099006|3023799007;
x-microsoft-antispam-message-info: ymsdCL9+NW4wVVgbO4lhmBtSCpc2JZ62RpKcp209oORXD4SEZRHIEddNmFlN2YuyYS6IYYXo2dmhWf+boEx6lk0EeZpEM533rPq+wGSOHDGqh6LEUqZJdiNdsTpXBaZ9OBW3va4YLW2gyGLn6F1U36QaOPsTaiuY43LH7DOPJ82xk75ysjEG5TLWxIFKYBydxJBYHeWgRoOqAh9GuwfSFiJM77YzMSOxX8s2wbG7WjHeUf65d6OCc5oMOqSqztzAKCfD3ghc8w8c4qXtfOxmMP3Yk2w4Ltkc2klgPeWOL5LL961Jn+Ei+96mGF/2A9VbwkgcrM6yd+w+CRD1DC8XkGQ9BcP59ekzPvI9o2n1brr/kqYtaAO34i/boKOXQ5v33/itdQB8YTF+cZiQtTjdcTtwwIx6x3k47Db+ug88ZfdWuDRabmrBkxNiAQ30NUpAZpAhH6t3wk1hpI3MEBRMveXZk+awbzRCkovCwGeYs+fI4ipgd7FeBuTez407ytjzxZ4igyf3Uo/V7MyGQ1UdzYQHwb7sVKdOadgnyZn238svylEUYxQJOItkRZMUE9qoEdIWJ9KftVXCBwtGdxtGv0d7LlpL0078Xd6YWhYY18ft2R3DRO/Oic72ocGAQqQsbP1lgXxDQlf+5M2KjnjXts2w+ujdJK3O1thw1sRkQaErF/L1HG3Ot78yCLCQpn5/0ojLDSxej/Qt15bp/HQFq7xTJGB/Ewm8W4ZaoUioMeI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS5PR12MB378793.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(22082099003)(38070700021)(261022105027099003)(10067099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261021123027099003)(261009223027099003)(261009221227099003)(261026140227099003)(261022113327099003)(261022075727099003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?xxMoFI3X/G1QRtHm1f1wpIGBxrg9Vp6fgtxOvDpi3RJOa8vE8lOp8lpUxEbS?=
 =?us-ascii?Q?GnZ/p8qEIKZ3M64+mIZ2SduqwFw4L/6COca7ItHjp+NUvIlvIvSR1KUjo6cA?=
 =?us-ascii?Q?lkb7WBTShl4sKDv79/iAl0RDkrPo/AKzqf2dpx3Jvp8hQc/iEHNOJko0JC1E?=
 =?us-ascii?Q?oH4+om/FKJRq4rNUDK+ZGGO9d0ZO/SKKJZBfNIlwA1W6GwqWP/A2wz2rqK8t?=
 =?us-ascii?Q?gvLdRrY/z2ZL7m7KMpJUA0bYyBoO5sECZOYI0Usl2YgZMm+Rz+BDPNmStY7a?=
 =?us-ascii?Q?Gi3sZQ5IqkyHHFBp3yIN0nIS6VDeGUnpENCjbaTnK4bwJG+bTT9Iv68kh+60?=
 =?us-ascii?Q?vsef7KH0Lljqh2CzNo83ZbrAvhVLAt+0OarXcB0eJP7IJ78XLQiXP+MXxaIZ?=
 =?us-ascii?Q?l1iyWAj9VATDvMcpB1KHDStRE5tlNw9prVJmFcPq90n9Q4OjD7NeDtb1wwyN?=
 =?us-ascii?Q?c6YSeoLjxTx/B8cki8SQkmYCiJe/hhzD2CgOeMEs3mKXNFtUkTpkkn2YFQ3q?=
 =?us-ascii?Q?AybrcnnaY9JTX8Jmf+5FqZskQD/RQbrbYEs6vlkZLvw4xYog9Fx+gL/nGoRU?=
 =?us-ascii?Q?TXhN5QQxyMO7qshhkHavw6LwvCh4E2TU2FvGmLesaizMkTNRHCzqrLQ9fcjt?=
 =?us-ascii?Q?i1MmGWQ/hOCBJl5EBleqcTwA0VrOR/ZWTmMgL+dG2FS1mIqX10ZArHsB/hQO?=
 =?us-ascii?Q?cU1u2/dqYToJWguFj1NayYOpd+9veLb6brznYfF13kXyXsQdljmIhelLuQVu?=
 =?us-ascii?Q?d6QH5/M5yHehhGrNBqzy4E0FgIh5lMdUQoFMZD4zlT8/g/DA/DN/9AVb8aBU?=
 =?us-ascii?Q?PjAEf0Q3dtj0ZfZtst0Ks+QI64Eo2JElmseHbsJlke2qhfQCd+MZPP/IKGMO?=
 =?us-ascii?Q?cecK524/Y4yIF/R8hTDWLZ1YWFp8LaJlPPbNwDWNxoIag9VwNKjTJO8/BIHa?=
 =?us-ascii?Q?hn+9oeiuG/66u7oHun69D+68G4MifBqaOyNFwWl+iqRJ3Rg2V7lwViACBRR0?=
 =?us-ascii?Q?/dFEq0DEoSAgAMDn5g/G/nm7wIrc4RkvWZsqgr5U+qNkHB+vrzic2jApqcrH?=
 =?us-ascii?Q?I2vzxd7Jop1jQ8Y47rQXei9Vn22V8gmNp27hw+h8jdTrU6MwMWDRfNnzMlis?=
 =?us-ascii?Q?B7uK4NnsTmZYzd+Q2tEDMr6yTKNr9Zxo/HTyAyh1Uy70lBeFWJYXDquBn+EA?=
 =?us-ascii?Q?mKH+jZJW/ExI911pElU3BNVA57UCxmzEgFxBYhddoO973+NycguGOAcDizXr?=
 =?us-ascii?Q?YPQK7acYhR+nKhsscoy4TeNvKiwq89Jsjf9KzJKbhNGqAmK9P/YC90QDcNpz?=
 =?us-ascii?Q?5qwZCcrt+ucebv8BNA+KT+cpQDefW10kXvqhe5SdGnvownp8DnF7xTohUe2v?=
 =?us-ascii?Q?tkCmYNDnbBsCrFJ3dSy2yPCuvrk4Na0fzFr77gSMpw+m1xmqhb2NXjr4coLE?=
 =?us-ascii?Q?upeaB1a0ydnJj2Dzb1kezjUzZWrENms2vMZ8RRVwbWdpsUVGkPiR8mezJEsY?=
 =?us-ascii?Q?E3j3OHSdD/Sl0rfEbDSxDECJ9Cf0978NXo/SkbplWY2hQ/EhPleGhPNNssm8?=
 =?us-ascii?Q?0wHngxvn5T5LpJaWD5KUfJilwAtUio1KGA+31YlqA+FhOKQrbpkEYDPU3Txu?=
 =?us-ascii?Q?FijTjgpi3bfpvt4nVY5E5d2jCyOWJ0luAH4YwnodQWzgtJaudtY2l6AA5FsC?=
 =?us-ascii?Q?l8HGTkeSDWAkRCZNzVoYHyzAjDGSJd2n4Bff6ibNoaXnX1tV?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB378793.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 060a3707-63b7-4777-c528-08df5bfa39ad
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 04:57:17.7150 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: npItQhQCVkUV6v/aXbVmp076DaMuGbFE+oGkiF0h+vwUd8Ja/abWjYnwsWf0TXfMmi6pEn4OJaFeM2f2sVMucg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6903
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

Series is

Reviewed-by: Asad Kamal <asad.kamal@amd.com>

Thanks & Regards
Asad

-----Original Message-----
From: Lazar, Lijo <Lijo.Lazar@amd.com>
Sent: Wednesday, December 16, 2026 3:37 PM
To: amd-gfx@lists.freedesktop.org
Cc: Zhang, Hawking <Hawking.Zhang@amd.com>; Deucher, Alexander <Alexander.D=
eucher@amd.com>; Kamal, Asad <Asad.Kamal@amd.com>; Wang, Kevin <Kevin.Wang@=
amd.com>
Subject: [PATCH 1/2] drm/amd/pm: Use attribute group for pm sysfs

The attr_update callbacks clear the write permission and the store callback=
 directly in the static device attribute table. The table is shared by all =
devices, so with a heterogeneous mix of GPUs the restrictions of one device=
 get applied to the others as well.

Define the attributes as individual const objects and register them through=
 an attribute group. For per-device visibility and mode are updated through=
 is_visible callback without modifying the shared attribute properties. Thi=
s also removes the attribute id enum, the per-device attribute list and the=
 unused to_amdgpu_device_attr() macro.

Fixes: 0525f29713bd ("drm/amd/powerplay: skip unsupported clock limit setti=
ngs on Arcturus V2")
Signed-off-by: Lijo Lazar <lijo.lazar@amd.com>
---
 drivers/gpu/drm/amd/pm/amdgpu_pm.c      | 365 +++++++++++-------------
 drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h |   1 -
 drivers/gpu/drm/amd/pm/inc/amdgpu_pm.h  |  64 +----
 3 files changed, 174 insertions(+), 256 deletions(-)

diff --git a/drivers/gpu/drm/amd/pm/amdgpu_pm.c b/drivers/gpu/drm/amd/pm/am=
dgpu_pm.c
index 65be0ccc4bf1..54b3edbccfb2 100644
--- a/drivers/gpu/drm/amd/pm/amdgpu_pm.c
+++ b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
@@ -40,7 +40,7 @@
 #define MAX_NUM_OF_FEATURES_PER_SUBSET         8
 #define MAX_NUM_OF_SUBSETS                     8

-#define DEVICE_ATTR_IS(_name)          (attr_id =3D=3D device_attr_id__##_=
name)
+#define DEVICE_ATTR_IS(_name)          (attr =3D=3D &pm_attr_##_name)

 struct od_attribute {
        struct kobj_attribute   attribute;
@@ -1733,8 +1733,8 @@ static ssize_t amdgpu_set_apu_thermal_cap(struct devi=
ce *dev,  }

 static int amdgpu_pm_metrics_attr_update(struct amdgpu_device *adev,
-                                        struct amdgpu_device_attr *attr,
-                                        uint32_t mask,
+                                        const struct amdgpu_device_attr *a=
ttr,
+                                        uint32_t mask, umode_t *mode,
                                         enum amdgpu_device_attr_states *st=
ates)  {
        if (amdgpu_dpm_get_pm_metrics(adev, NULL, 0) =3D=3D -EOPNOTSUPP) @@=
 -1910,8 +1910,10 @@ static ssize_t amdgpu_set_smartshift_bias(struct devic=
e *dev,
        return count;
 }

-static int ss_power_attr_update(struct amdgpu_device *adev, struct amdgpu_=
device_attr *attr,
-                               uint32_t mask, enum amdgpu_device_attr_stat=
es *states)
+static int ss_power_attr_update(struct amdgpu_device *adev,
+                               const struct amdgpu_device_attr *attr,
+                               uint32_t mask, umode_t *mode,
+                               enum amdgpu_device_attr_states *states)
 {
        if (!amdgpu_device_supports_smart_shift(adev))
                *states =3D ATTR_STATE_UNSUPPORTED;
@@ -1919,8 +1921,10 @@ static int ss_power_attr_update(struct amdgpu_device=
 *adev, struct amdgpu_device
        return 0;
 }

-static int ss_bias_attr_update(struct amdgpu_device *adev, struct amdgpu_d=
evice_attr *attr,
-                              uint32_t mask, enum amdgpu_device_attr_state=
s *states)
+static int ss_bias_attr_update(struct amdgpu_device *adev,
+                              const struct amdgpu_device_attr *attr,
+                              uint32_t mask, umode_t *mode,
+                              enum amdgpu_device_attr_states *states)
 {
        uint32_t ss_power;

@@ -1936,8 +1940,10 @@ static int ss_bias_attr_update(struct amdgpu_device =
*adev, struct amdgpu_device_
        return 0;
 }

-static int pp_od_clk_voltage_attr_update(struct amdgpu_device *adev, struc=
t amdgpu_device_attr *attr,
-                                        uint32_t mask, enum amdgpu_device_=
attr_states *states)
+static int pp_od_clk_voltage_attr_update(struct amdgpu_device *adev,
+                                        const struct amdgpu_device_attr *a=
ttr,
+                                        uint32_t mask, umode_t *mode,
+                                        enum amdgpu_device_attr_states *st=
ates)
 {
        *states =3D ATTR_STATE_SUPPORTED;

@@ -1959,10 +1965,11 @@ static int pp_od_clk_voltage_attr_update(struct amd=
gpu_device *adev, struct amdg
        return 0;
 }

-static int pp_dpm_dcefclk_attr_update(struct amdgpu_device *adev, struct a=
mdgpu_device_attr *attr,
-                                     uint32_t mask, enum amdgpu_device_att=
r_states *states)
+static int pp_dpm_dcefclk_attr_update(struct amdgpu_device *adev,
+                                     const struct amdgpu_device_attr *attr=
,
+                                     uint32_t mask, umode_t *mode,
+                                     enum amdgpu_device_attr_states *state=
s)
 {
-       struct device_attribute *dev_attr =3D &attr->dev_attr;
        uint32_t gc_ver;

        *states =3D ATTR_STATE_SUPPORTED;
@@ -1983,19 +1990,108 @@ static int pp_dpm_dcefclk_attr_update(struct amdgp=
u_device *adev, struct amdgpu_
         * setting should not be allowed from VF if not in one VF mode.
         */
        if (gc_ver >=3D IP_VERSION(10, 0, 0) ||
-           (amdgpu_sriov_multi_vf_mode(adev))) {
-               dev_attr->attr.mode &=3D ~S_IWUGO;
-               dev_attr->store =3D NULL;
-       }
+           (amdgpu_sriov_multi_vf_mode(adev)))
+               *mode &=3D ~0222;

        return 0;
 }

-static int pp_dpm_clk_default_attr_update(struct amdgpu_device *adev, stru=
ct amdgpu_device_attr *attr,
-                                         uint32_t mask, enum amdgpu_device=
_attr_states *states)
+static int pp_dpm_clk_default_attr_update(struct amdgpu_device *adev,
+                                         const struct amdgpu_device_attr *=
attr,
+                                         uint32_t mask, umode_t *mode,
+                                         enum amdgpu_device_attr_states *s=
tates);
+
+AMDGPU_DEVICE_ATTR_RW(power_dpm_state,                         ATTR_FLAG_B=
ASIC|ATTR_FLAG_ONEVF);
+AMDGPU_DEVICE_ATTR_RW(power_dpm_force_performance_level,       ATTR_FLAG_B=
ASIC|ATTR_FLAG_ONEVF);
+AMDGPU_DEVICE_ATTR_RO(pp_num_states,                           ATTR_FLAG_B=
ASIC|ATTR_FLAG_ONEVF);
+AMDGPU_DEVICE_ATTR_RO(pp_cur_state,                            ATTR_FLAG_B=
ASIC|ATTR_FLAG_ONEVF);
+AMDGPU_DEVICE_ATTR_RW(pp_force_state,                          ATTR_FLAG_B=
ASIC|ATTR_FLAG_ONEVF);
+AMDGPU_DEVICE_ATTR_RW(pp_table,                                        ATT=
R_FLAG_BASIC);
+AMDGPU_DEVICE_ATTR_RW(pp_dpm_sclk,                             ATTR_FLAG_B=
ASIC|ATTR_FLAG_ONEVF,
+                     .attr_update =3D pp_dpm_clk_default_attr_update);
+AMDGPU_DEVICE_ATTR_RW(pp_dpm_mclk,                             ATTR_FLAG_B=
ASIC|ATTR_FLAG_ONEVF,
+                     .attr_update =3D pp_dpm_clk_default_attr_update);
+AMDGPU_DEVICE_ATTR_RW(pp_dpm_socclk,                           ATTR_FLAG_B=
ASIC|ATTR_FLAG_ONEVF,
+                     .attr_update =3D pp_dpm_clk_default_attr_update);
+AMDGPU_DEVICE_ATTR_RW(pp_dpm_fclk,                             ATTR_FLAG_B=
ASIC|ATTR_FLAG_ONEVF,
+                     .attr_update =3D pp_dpm_clk_default_attr_update);
+AMDGPU_DEVICE_ATTR_RW(pp_dpm_vclk,                             ATTR_FLAG_B=
ASIC|ATTR_FLAG_ONEVF,
+                     .attr_update =3D pp_dpm_clk_default_attr_update);
+AMDGPU_DEVICE_ATTR_RW(pp_dpm_vclk1,                            ATTR_FLAG_B=
ASIC|ATTR_FLAG_ONEVF,
+                     .attr_update =3D pp_dpm_clk_default_attr_update);
+AMDGPU_DEVICE_ATTR_RW(pp_dpm_dclk,                             ATTR_FLAG_B=
ASIC|ATTR_FLAG_ONEVF,
+                     .attr_update =3D pp_dpm_clk_default_attr_update);
+AMDGPU_DEVICE_ATTR_RW(pp_dpm_dclk1,                            ATTR_FLAG_B=
ASIC|ATTR_FLAG_ONEVF,
+                     .attr_update =3D pp_dpm_clk_default_attr_update);
+AMDGPU_DEVICE_ATTR_RW(pp_dpm_dcefclk,                          ATTR_FLAG_B=
ASIC|ATTR_FLAG_ONEVF,
+                     .attr_update =3D pp_dpm_dcefclk_attr_update);
+AMDGPU_DEVICE_ATTR_RW(pp_dpm_pcie,                             ATTR_FLAG_B=
ASIC|ATTR_FLAG_ONEVF,
+                     .attr_update =3D pp_dpm_clk_default_attr_update);
+AMDGPU_DEVICE_ATTR_RW(pp_sclk_od,                              ATTR_FLAG_B=
ASIC);
+AMDGPU_DEVICE_ATTR_RW(pp_mclk_od,                              ATTR_FLAG_B=
ASIC);
+AMDGPU_DEVICE_ATTR_RW(pp_power_profile_mode,                   ATTR_FLAG_B=
ASIC|ATTR_FLAG_ONEVF);
+AMDGPU_DEVICE_ATTR_RW(pp_od_clk_voltage,                       ATTR_FLAG_B=
ASIC,
+                     .attr_update =3D pp_od_clk_voltage_attr_update);
+AMDGPU_DEVICE_ATTR_RO(gpu_busy_percent,                                ATT=
R_FLAG_BASIC|ATTR_FLAG_ONEVF);
+AMDGPU_DEVICE_ATTR_RO(mem_busy_percent,                                ATT=
R_FLAG_BASIC|ATTR_FLAG_ONEVF);
+AMDGPU_DEVICE_ATTR_RO(vcn_busy_percent,                                ATT=
R_FLAG_BASIC|ATTR_FLAG_ONEVF);
+AMDGPU_DEVICE_ATTR_RO(pcie_bw,                                 ATTR_FLAG_B=
ASIC);
+AMDGPU_DEVICE_ATTR_RW(pp_features,                             ATTR_FLAG_B=
ASIC|ATTR_FLAG_ONEVF);
+AMDGPU_DEVICE_ATTR_RO(unique_id,                               ATTR_FLAG_B=
ASIC|ATTR_FLAG_ONEVF);
+AMDGPU_DEVICE_ATTR_RW(thermal_throttling_logging,              ATTR_FLAG_B=
ASIC|ATTR_FLAG_ONEVF);
+AMDGPU_DEVICE_ATTR_RW(apu_thermal_cap,                         ATTR_FLAG_B=
ASIC|ATTR_FLAG_ONEVF);
+AMDGPU_DEVICE_ATTR_RO(gpu_metrics,                             ATTR_FLAG_B=
ASIC|ATTR_FLAG_ONEVF);
+AMDGPU_DEVICE_ATTR_RO(smartshift_apu_power,                    ATTR_FLAG_B=
ASIC,
+                     .attr_update =3D ss_power_attr_update);
+AMDGPU_DEVICE_ATTR_RO(smartshift_dgpu_power,                   ATTR_FLAG_B=
ASIC,
+                     .attr_update =3D ss_power_attr_update);
+AMDGPU_DEVICE_ATTR_RW(smartshift_bias,                         ATTR_FLAG_B=
ASIC,
+                     .attr_update =3D ss_bias_attr_update);
+AMDGPU_DEVICE_ATTR_RO(pm_metrics,                              ATTR_FLAG_B=
ASIC,
+                     .attr_update =3D amdgpu_pm_metrics_attr_update);
+
+static const struct attribute *const amdgpu_pm_attrs[] =3D {
+       AMDGPU_DEVICE_ATTR_PTR(power_dpm_state),
+       AMDGPU_DEVICE_ATTR_PTR(power_dpm_force_performance_level),
+       AMDGPU_DEVICE_ATTR_PTR(pp_num_states),
+       AMDGPU_DEVICE_ATTR_PTR(pp_cur_state),
+       AMDGPU_DEVICE_ATTR_PTR(pp_force_state),
+       AMDGPU_DEVICE_ATTR_PTR(pp_table),
+       AMDGPU_DEVICE_ATTR_PTR(pp_dpm_sclk),
+       AMDGPU_DEVICE_ATTR_PTR(pp_dpm_mclk),
+       AMDGPU_DEVICE_ATTR_PTR(pp_dpm_socclk),
+       AMDGPU_DEVICE_ATTR_PTR(pp_dpm_fclk),
+       AMDGPU_DEVICE_ATTR_PTR(pp_dpm_vclk),
+       AMDGPU_DEVICE_ATTR_PTR(pp_dpm_vclk1),
+       AMDGPU_DEVICE_ATTR_PTR(pp_dpm_dclk),
+       AMDGPU_DEVICE_ATTR_PTR(pp_dpm_dclk1),
+       AMDGPU_DEVICE_ATTR_PTR(pp_dpm_dcefclk),
+       AMDGPU_DEVICE_ATTR_PTR(pp_dpm_pcie),
+       AMDGPU_DEVICE_ATTR_PTR(pp_sclk_od),
+       AMDGPU_DEVICE_ATTR_PTR(pp_mclk_od),
+       AMDGPU_DEVICE_ATTR_PTR(pp_power_profile_mode),
+       AMDGPU_DEVICE_ATTR_PTR(pp_od_clk_voltage),
+       AMDGPU_DEVICE_ATTR_PTR(gpu_busy_percent),
+       AMDGPU_DEVICE_ATTR_PTR(mem_busy_percent),
+       AMDGPU_DEVICE_ATTR_PTR(vcn_busy_percent),
+       AMDGPU_DEVICE_ATTR_PTR(pcie_bw),
+       AMDGPU_DEVICE_ATTR_PTR(pp_features),
+       AMDGPU_DEVICE_ATTR_PTR(unique_id),
+       AMDGPU_DEVICE_ATTR_PTR(thermal_throttling_logging),
+       AMDGPU_DEVICE_ATTR_PTR(apu_thermal_cap),
+       AMDGPU_DEVICE_ATTR_PTR(gpu_metrics),
+       AMDGPU_DEVICE_ATTR_PTR(smartshift_apu_power),
+       AMDGPU_DEVICE_ATTR_PTR(smartshift_dgpu_power),
+       AMDGPU_DEVICE_ATTR_PTR(smartshift_bias),
+       AMDGPU_DEVICE_ATTR_PTR(pm_metrics),
+       NULL
+};
+
+static int pp_dpm_clk_default_attr_update(struct amdgpu_device *adev,
+                                         const struct amdgpu_device_attr *=
attr,
+                                         uint32_t mask, umode_t *mode,
+                                         enum amdgpu_device_attr_states *s=
tates)
 {
-       struct device_attribute *dev_attr =3D &attr->dev_attr;
-       enum amdgpu_device_attr_id attr_id =3D attr->attr_id;
        uint32_t mp1_ver =3D amdgpu_ip_version(adev, MP1_HWIP, 0);
        uint32_t gc_ver =3D amdgpu_ip_version(adev, GC_HWIP, 0);

@@ -2068,18 +2164,15 @@ static int pp_dpm_clk_default_attr_update(struct am=
dgpu_device *adev, struct amd
                /* Arcturus does not support standalone mclk/socclk/fclk le=
vel setting */
                if (DEVICE_ATTR_IS(pp_dpm_mclk) ||
                    DEVICE_ATTR_IS(pp_dpm_socclk) ||
-                   DEVICE_ATTR_IS(pp_dpm_fclk)) {
-                       dev_attr->attr.mode &=3D ~S_IWUGO;
-                       dev_attr->store =3D NULL;
-               }
+                   DEVICE_ATTR_IS(pp_dpm_fclk))
+                       *mode &=3D ~0222;
                break;
        case IP_VERSION(9, 4, 2):
                if (DEVICE_ATTR_IS(pp_dpm_mclk) ||
                    DEVICE_ATTR_IS(pp_dpm_socclk)) {
                        /* Aldebaran mclk/socclk DPM only supports voltage =
control,
                         * not allow to set dpm level directly */
-                       dev_attr->attr.mode &=3D ~S_IWUGO;
-                       dev_attr->store =3D NULL;
+                       *mode &=3D ~0222;
                } else if (DEVICE_ATTR_IS(pp_dpm_fclk) ||
                           DEVICE_ATTR_IS(pp_dpm_pcie)) {
                        /* Aldebaran does not support fclk/pcie dpm */ @@ -=
2091,10 +2184,8 @@ static int pp_dpm_clk_default_attr_update(struct amdgpu_=
device *adev, struct amd
        }

        /* setting should not be allowed from VF if not in one VF mode */
-       if (amdgpu_sriov_vf(adev) && amdgpu_sriov_is_pp_one_vf(adev)) {
-               dev_attr->attr.mode &=3D ~S_IWUGO;
-               dev_attr->store =3D NULL;
-       }
+       if (amdgpu_sriov_vf(adev) && amdgpu_sriov_is_pp_one_vf(adev))
+               *mode &=3D ~0222;

        return 0;
 }
@@ -2602,62 +2693,11 @@ const struct attribute_group amdgpu_pm_policy_attr_=
group =3D {
        .is_visible =3D amdgpu_pm_policy_attr_visible,  };

-static struct amdgpu_device_attr amdgpu_device_attrs[] =3D {
-       AMDGPU_DEVICE_ATTR_RW(power_dpm_state,                          ATT=
R_FLAG_BASIC|ATTR_FLAG_ONEVF),
-       AMDGPU_DEVICE_ATTR_RW(power_dpm_force_performance_level,        ATT=
R_FLAG_BASIC|ATTR_FLAG_ONEVF),
-       AMDGPU_DEVICE_ATTR_RO(pp_num_states,                            ATT=
R_FLAG_BASIC|ATTR_FLAG_ONEVF),
-       AMDGPU_DEVICE_ATTR_RO(pp_cur_state,                             ATT=
R_FLAG_BASIC|ATTR_FLAG_ONEVF),
-       AMDGPU_DEVICE_ATTR_RW(pp_force_state,                           ATT=
R_FLAG_BASIC|ATTR_FLAG_ONEVF),
-       AMDGPU_DEVICE_ATTR_RW(pp_table,                                 ATT=
R_FLAG_BASIC),
-       AMDGPU_DEVICE_ATTR_RW(pp_dpm_sclk,                              ATT=
R_FLAG_BASIC|ATTR_FLAG_ONEVF,
-                             .attr_update =3D pp_dpm_clk_default_attr_upda=
te),
-       AMDGPU_DEVICE_ATTR_RW(pp_dpm_mclk,                              ATT=
R_FLAG_BASIC|ATTR_FLAG_ONEVF,
-                             .attr_update =3D pp_dpm_clk_default_attr_upda=
te),
-       AMDGPU_DEVICE_ATTR_RW(pp_dpm_socclk,                            ATT=
R_FLAG_BASIC|ATTR_FLAG_ONEVF,
-                             .attr_update =3D pp_dpm_clk_default_attr_upda=
te),
-       AMDGPU_DEVICE_ATTR_RW(pp_dpm_fclk,                              ATT=
R_FLAG_BASIC|ATTR_FLAG_ONEVF,
-                             .attr_update =3D pp_dpm_clk_default_attr_upda=
te),
-       AMDGPU_DEVICE_ATTR_RW(pp_dpm_vclk,                              ATT=
R_FLAG_BASIC|ATTR_FLAG_ONEVF,
-                             .attr_update =3D pp_dpm_clk_default_attr_upda=
te),
-       AMDGPU_DEVICE_ATTR_RW(pp_dpm_vclk1,                             ATT=
R_FLAG_BASIC|ATTR_FLAG_ONEVF,
-                             .attr_update =3D pp_dpm_clk_default_attr_upda=
te),
-       AMDGPU_DEVICE_ATTR_RW(pp_dpm_dclk,                              ATT=
R_FLAG_BASIC|ATTR_FLAG_ONEVF,
-                             .attr_update =3D pp_dpm_clk_default_attr_upda=
te),
-       AMDGPU_DEVICE_ATTR_RW(pp_dpm_dclk1,                             ATT=
R_FLAG_BASIC|ATTR_FLAG_ONEVF,
-                             .attr_update =3D pp_dpm_clk_default_attr_upda=
te),
-       AMDGPU_DEVICE_ATTR_RW(pp_dpm_dcefclk,                           ATT=
R_FLAG_BASIC|ATTR_FLAG_ONEVF,
-                             .attr_update =3D pp_dpm_dcefclk_attr_update),
-       AMDGPU_DEVICE_ATTR_RW(pp_dpm_pcie,                              ATT=
R_FLAG_BASIC|ATTR_FLAG_ONEVF,
-                             .attr_update =3D pp_dpm_clk_default_attr_upda=
te),
-       AMDGPU_DEVICE_ATTR_RW(pp_sclk_od,                               ATT=
R_FLAG_BASIC),
-       AMDGPU_DEVICE_ATTR_RW(pp_mclk_od,                               ATT=
R_FLAG_BASIC),
-       AMDGPU_DEVICE_ATTR_RW(pp_power_profile_mode,                    ATT=
R_FLAG_BASIC|ATTR_FLAG_ONEVF),
-       AMDGPU_DEVICE_ATTR_RW(pp_od_clk_voltage,                        ATT=
R_FLAG_BASIC,
-                             .attr_update =3D pp_od_clk_voltage_attr_updat=
e),
-       AMDGPU_DEVICE_ATTR_RO(gpu_busy_percent,                         ATT=
R_FLAG_BASIC|ATTR_FLAG_ONEVF),
-       AMDGPU_DEVICE_ATTR_RO(mem_busy_percent,                         ATT=
R_FLAG_BASIC|ATTR_FLAG_ONEVF),
-       AMDGPU_DEVICE_ATTR_RO(vcn_busy_percent,                         ATT=
R_FLAG_BASIC|ATTR_FLAG_ONEVF),
-       AMDGPU_DEVICE_ATTR_RO(pcie_bw,                                  ATT=
R_FLAG_BASIC),
-       AMDGPU_DEVICE_ATTR_RW(pp_features,                              ATT=
R_FLAG_BASIC|ATTR_FLAG_ONEVF),
-       AMDGPU_DEVICE_ATTR_RO(unique_id,                                ATT=
R_FLAG_BASIC|ATTR_FLAG_ONEVF),
-       AMDGPU_DEVICE_ATTR_RW(thermal_throttling_logging,               ATT=
R_FLAG_BASIC|ATTR_FLAG_ONEVF),
-       AMDGPU_DEVICE_ATTR_RW(apu_thermal_cap,                          ATT=
R_FLAG_BASIC|ATTR_FLAG_ONEVF),
-       AMDGPU_DEVICE_ATTR_RO(gpu_metrics,                              ATT=
R_FLAG_BASIC|ATTR_FLAG_ONEVF),
-       AMDGPU_DEVICE_ATTR_RO(smartshift_apu_power,                     ATT=
R_FLAG_BASIC,
-                             .attr_update =3D ss_power_attr_update),
-       AMDGPU_DEVICE_ATTR_RO(smartshift_dgpu_power,                    ATT=
R_FLAG_BASIC,
-                             .attr_update =3D ss_power_attr_update),
-       AMDGPU_DEVICE_ATTR_RW(smartshift_bias,                          ATT=
R_FLAG_BASIC,
-                             .attr_update =3D ss_bias_attr_update),
-       AMDGPU_DEVICE_ATTR_RO(pm_metrics,                               ATT=
R_FLAG_BASIC,
-                             .attr_update =3D amdgpu_pm_metrics_attr_updat=
e),
-};
-
-static int default_attr_update(struct amdgpu_device *adev, struct amdgpu_d=
evice_attr *attr,
-                              uint32_t mask, enum amdgpu_device_attr_state=
s *states)
+static int default_attr_update(struct amdgpu_device *adev,
+                              const struct amdgpu_device_attr *attr,
+                              uint32_t mask, umode_t *mode,
+                              enum amdgpu_device_attr_states *states)
 {
-       struct device_attribute *dev_attr =3D &attr->dev_attr;
-       enum amdgpu_device_attr_id attr_id =3D attr->attr_id;
        uint32_t gc_ver =3D amdgpu_ip_version(adev, GC_HWIP, 0);

        if (!(attr->flags & mask)) {
@@ -2721,10 +2761,8 @@ static int default_attr_update(struct amdgpu_device =
*adev, struct amdgpu_device_
                    gc_ver < IP_VERSION(9, 0, 0))
                        *states =3D ATTR_STATE_UNSUPPORTED;

-               if (adev->scpm_enabled) {
-                       dev_attr->attr.mode &=3D ~S_IWUGO;
-                       dev_attr->store =3D NULL;
-               }
+               if (adev->scpm_enabled)
+                       *mode &=3D ~0222;
        } else if (DEVICE_ATTR_IS(gpu_metrics)) {
                if (gc_ver < IP_VERSION(9, 1, 0))
                        *states =3D ATTR_STATE_UNSUPPORTED;
@@ -2759,10 +2797,8 @@ static int default_attr_update(struct amdgpu_device =
*adev, struct amdgpu_device_
        switch (gc_ver) {
        case IP_VERSION(10, 3, 0):
                if (DEVICE_ATTR_IS(power_dpm_force_performance_level) &&
-                   amdgpu_sriov_vf(adev)) {
-                       dev_attr->attr.mode &=3D ~0222;
-                       dev_attr->store =3D NULL;
-               }
+                   amdgpu_sriov_vf(adev))
+                       *mode &=3D ~0222;
                break;
        default:
                break;
@@ -2771,103 +2807,50 @@ static int default_attr_update(struct amdgpu_devic=
e *adev, struct amdgpu_device_
        return 0;
 }

-
-static int amdgpu_device_attr_create(struct amdgpu_device *adev,
-                                    struct amdgpu_device_attr *attr,
-                                    uint32_t mask, struct list_head *attr_=
list)
+static uint32_t amdgpu_pm_attr_mask(struct amdgpu_device *adev)
 {
-       int ret =3D 0;
-       enum amdgpu_device_attr_states attr_states =3D ATTR_STATE_SUPPORTED=
;
-       struct amdgpu_device_attr_entry *attr_entry;
-       struct device_attribute *dev_attr;
-       const char *name;
-
-       int (*attr_update)(struct amdgpu_device *adev, struct amdgpu_device=
_attr *attr,
-                          uint32_t mask, enum amdgpu_device_attr_states *s=
tates) =3D default_attr_update;
-
-       if (!attr)
-               return -EINVAL;
-
-       dev_attr =3D &attr->dev_attr;
-       name =3D dev_attr->attr.name;
-
-       attr_update =3D attr->attr_update ? attr->attr_update : default_att=
r_update;
-
-       ret =3D attr_update(adev, attr, mask, &attr_states);
-       if (ret) {
-               dev_err(adev->dev, "failed to update device file %s, ret =
=3D %d\n",
-                       name, ret);
-               return ret;
-       }
-
-       if (attr_states =3D=3D ATTR_STATE_UNSUPPORTED)
+       switch (amdgpu_virt_get_sriov_vf_mode(adev)) {
+       case SRIOV_VF_MODE_ONE_VF:
+               return ATTR_FLAG_ONEVF;
+       case SRIOV_VF_MODE_MULTI_VF:
                return 0;
-
-       ret =3D device_create_file(adev->dev, dev_attr);
-       if (ret) {
-               dev_err(adev->dev, "failed to create device file %s, ret =
=3D %d\n",
-                       name, ret);
+       case SRIOV_VF_MODE_BARE_METAL:
+       default:
+               return ATTR_FLAG_MASK_ALL;
        }
-
-       attr_entry =3D kmalloc_obj(*attr_entry);
-       if (!attr_entry)
-               return -ENOMEM;
-
-       attr_entry->attr =3D attr;
-       INIT_LIST_HEAD(&attr_entry->entry);
-
-       list_add_tail(&attr_entry->entry, attr_list);
-
-       return ret;
 }

-static void amdgpu_device_attr_remove(struct amdgpu_device *adev, struct a=
mdgpu_device_attr *attr)
+static umode_t amdgpu_pm_attr_is_visible(struct kobject *kobj,
+                                        const struct attribute *attr, int =
n)
 {
-       struct device_attribute *dev_attr =3D &attr->dev_attr;
-
-       device_remove_file(adev->dev, dev_attr);
-}
-
-static void amdgpu_device_attr_remove_groups(struct amdgpu_device *adev,
-                                            struct list_head *attr_list);
-
-static int amdgpu_device_attr_create_groups(struct amdgpu_device *adev,
-                                           struct amdgpu_device_attr *attr=
s,
-                                           uint32_t counts,
-                                           uint32_t mask,
-                                           struct list_head *attr_list)
-{
-       int ret =3D 0;
-       uint32_t i =3D 0;
+       enum amdgpu_device_attr_states states =3D ATTR_STATE_SUPPORTED;
+       const struct amdgpu_device_attr *pm_attr;
+       struct device *dev =3D kobj_to_dev(kobj);
+       struct drm_device *ddev =3D dev_get_drvdata(dev);
+       struct amdgpu_device *adev =3D drm_to_adev(ddev);
+       umode_t mode =3D attr->mode;
+       uint32_t mask;
+       int ret;

-       for (i =3D 0; i < counts; i++) {
-               ret =3D amdgpu_device_attr_create(adev, &attrs[i], mask, at=
tr_list);
-               if (ret)
-                       goto failed;
-       }
+       mask =3D amdgpu_pm_attr_mask(adev);
+       pm_attr =3D container_of_const(attr, struct amdgpu_device_attr,
+                                    dev_attr.attr);

-       return 0;
+       if (pm_attr->attr_update)
+               ret =3D pm_attr->attr_update(adev, pm_attr, mask, &mode, &s=
tates);
+       else
+               ret =3D default_attr_update(adev, pm_attr, mask, &mode, &st=
ates);

-failed:
-       amdgpu_device_attr_remove_groups(adev, attr_list);
+       if (ret || states =3D=3D ATTR_STATE_UNSUPPORTED)
+               return 0;

-       return ret;
+       return mode;
 }

-static void amdgpu_device_attr_remove_groups(struct amdgpu_device *adev,
-                                            struct list_head *attr_list)
-{
-       struct amdgpu_device_attr_entry *entry, *entry_tmp;
-
-       if (list_empty(attr_list))
-               return ;
-
-       list_for_each_entry_safe(entry, entry_tmp, attr_list, entry) {
-               amdgpu_device_attr_remove(adev, entry->attr);
-               list_del(&entry->entry);
-               kfree(entry);
-       }
-}
+static const struct attribute_group amdgpu_pm_attr_group =3D {
+       .attrs_const =3D amdgpu_pm_attrs,
+       .is_visible_const =3D amdgpu_pm_attr_is_visible, };

 static ssize_t amdgpu_hwmon_show_temp(struct device *dev,
                                      struct device_attribute *attr, @@ -47=
91,15 +4774,12 @@ static void amdgpu_pm_npm_sysfs_init(struct amdgpu_device=
 *adev)  int amdgpu_pm_sysfs_init(struct amdgpu_device *adev)  {
        enum amdgpu_sriov_vf_mode mode;
-       uint32_t mask =3D 0;
        uint32_t tmp;
        int ret;

        if (adev->pm.sysfs_initialized)
                return 0;

-       INIT_LIST_HEAD(&adev->pm.pm_attr_list);
-
        if (adev->pm.dpm_enabled =3D=3D 0)
                return 0;

@@ -4817,24 +4797,7 @@ int amdgpu_pm_sysfs_init(struct amdgpu_device *adev)
                }
        }

-       switch (mode) {
-       case SRIOV_VF_MODE_ONE_VF:
-               mask =3D ATTR_FLAG_ONEVF;
-               break;
-       case SRIOV_VF_MODE_MULTI_VF:
-               mask =3D 0;
-               break;
-       case SRIOV_VF_MODE_BARE_METAL:
-       default:
-               mask =3D ATTR_FLAG_MASK_ALL;
-               break;
-       }
-
-       ret =3D amdgpu_device_attr_create_groups(adev,
-                                              amdgpu_device_attrs,
-                                              ARRAY_SIZE(amdgpu_device_att=
rs),
-                                              mask,
-                                              &adev->pm.pm_attr_list);
+       ret =3D device_add_group(adev->dev, &amdgpu_pm_attr_group);
        if (ret)
                goto err_out0;

@@ -4875,7 +4838,7 @@ int amdgpu_pm_sysfs_init(struct amdgpu_device *adev)
        return 0;

 err_out1:
-       amdgpu_device_attr_remove_groups(adev, &adev->pm.pm_attr_list);
+       device_remove_group(adev->dev, &amdgpu_pm_attr_group);
 err_out0:
        if (adev->pm.int_hwmon_dev)
                hwmon_device_unregister(adev->pm.int_hwmon_dev);
@@ -4890,7 +4853,7 @@ void amdgpu_pm_sysfs_fini(struct amdgpu_device *adev)
        if (adev->pm.int_hwmon_dev)
                hwmon_device_unregister(adev->pm.int_hwmon_dev);

-       amdgpu_device_attr_remove_groups(adev, &adev->pm.pm_attr_list);
+       device_remove_group(adev->dev, &amdgpu_pm_attr_group);
 }

 /*
diff --git a/drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h b/drivers/gpu/drm/amd/=
pm/inc/amdgpu_dpm.h
index 8ae3fcc016f8..89dfadee4b98 100644
--- a/drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h
+++ b/drivers/gpu/drm/amd/pm/inc/amdgpu_dpm.h
@@ -367,7 +367,6 @@ struct amdgpu_pm {
        struct amdgpu_smu_i2c_bus smu_i2c[MAX_SMU_I2C_BUSES];
        struct i2c_adapter     *ras_eeprom_i2c_bus;
        struct i2c_adapter     *fru_eeprom_i2c_bus;
-       struct list_head        pm_attr_list;

        atomic_t                pwr_state[AMD_IP_BLOCK_TYPE_NUM];

diff --git a/drivers/gpu/drm/amd/pm/inc/amdgpu_pm.h b/drivers/gpu/drm/amd/p=
m/inc/amdgpu_pm.h
index c12ced32f780..f9742abdfa50 100644
--- a/drivers/gpu/drm/amd/pm/inc/amdgpu_pm.h
+++ b/drivers/gpu/drm/amd/pm/inc/amdgpu_pm.h
@@ -43,66 +43,20 @@ enum amdgpu_device_attr_states {
        ATTR_STATE_SUPPORTED,
 };

-enum amdgpu_device_attr_id {
-       device_attr_id__unknown =3D -1,
-       device_attr_id__power_dpm_state =3D 0,
-       device_attr_id__power_dpm_force_performance_level,
-       device_attr_id__pp_num_states,
-       device_attr_id__pp_cur_state,
-       device_attr_id__pp_force_state,
-       device_attr_id__pp_table,
-       device_attr_id__pp_dpm_sclk,
-       device_attr_id__pp_dpm_mclk,
-       device_attr_id__pp_dpm_socclk,
-       device_attr_id__pp_dpm_fclk,
-       device_attr_id__pp_dpm_vclk,
-       device_attr_id__pp_dpm_vclk1,
-       device_attr_id__pp_dpm_dclk,
-       device_attr_id__pp_dpm_dclk1,
-       device_attr_id__pp_dpm_dcefclk,
-       device_attr_id__pp_dpm_pcie,
-       device_attr_id__pp_sclk_od,
-       device_attr_id__pp_mclk_od,
-       device_attr_id__pp_power_profile_mode,
-       device_attr_id__pp_od_clk_voltage,
-       device_attr_id__gpu_busy_percent,
-       device_attr_id__mem_busy_percent,
-       device_attr_id__vcn_busy_percent,
-       device_attr_id__pcie_bw,
-       device_attr_id__pp_features,
-       device_attr_id__unique_id,
-       device_attr_id__thermal_throttling_logging,
-       device_attr_id__apu_thermal_cap,
-       device_attr_id__gpu_metrics,
-       device_attr_id__smartshift_apu_power,
-       device_attr_id__smartshift_dgpu_power,
-       device_attr_id__smartshift_bias,
-       device_attr_id__pm_metrics,
-       device_attr_id__count,
-};
-
 struct amdgpu_device_attr {
        struct device_attribute dev_attr;
-       enum amdgpu_device_attr_id attr_id;
        enum amdgpu_device_attr_flags flags;
-       int (*attr_update)(struct amdgpu_device *adev, struct amdgpu_device=
_attr *attr,
-                          uint32_t mask, enum amdgpu_device_attr_states *s=
tates);
-
+       int (*attr_update)(struct amdgpu_device *adev,
+                          const struct amdgpu_device_attr *attr,
+                          uint32_t mask, umode_t *mode,
+                          enum amdgpu_device_attr_states *states);
 };

-struct amdgpu_device_attr_entry {
-       struct list_head entry;
-       struct amdgpu_device_attr *attr;
-};
-
-#define to_amdgpu_device_attr(_dev_attr) \
-       container_of(_dev_attr, struct amdgpu_device_attr, dev_attr)
-
 #define __AMDGPU_DEVICE_ATTR(_name, _mode, _show, _store, _flags, ...) \
-       { .dev_attr =3D __ATTR(_name, _mode, _show, _store),              \
-         .attr_id =3D device_attr_id__##_name,                           \
-         .flags =3D _flags,                                              \
-         ##__VA_ARGS__, }
+       static const struct amdgpu_device_attr pm_attr_##_name =3D {      \
+               .dev_attr =3D __ATTR(_name, _mode, _show, _store),        \
+               .flags =3D _flags,                                        \
+               ##__VA_ARGS__, }

 #define AMDGPU_DEVICE_ATTR(_name, _mode, _flags, ...)                  \
        __AMDGPU_DEVICE_ATTR(_name, _mode,                              \
@@ -118,6 +72,8 @@ struct amdgpu_device_attr_entry {
                             amdgpu_get_##_name, NULL,                  \
                             _flags, ##__VA_ARGS__)

+#define AMDGPU_DEVICE_ATTR_PTR(_name)  (&pm_attr_##_name.dev_attr.attr)
+
 int amdgpu_pm_sysfs_init(struct amdgpu_device *adev);  int amdgpu_pm_virt_=
sysfs_init(struct amdgpu_device *adev);  void amdgpu_pm_sysfs_fini(struct a=
mdgpu_device *adev);
--
2.49.0

