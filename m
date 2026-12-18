Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB0DA606A31D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 03:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VNa0/mCY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 75A7510E2A8;
	Fri, 18 Dec 2026 03:24:05 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013051.outbound.protection.outlook.com
 [40.93.196.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9705E10E2A8
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 03:23:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sVwKO1+Rwwcupgn6pxOhkngm4GRoLVw1QCre7cLYN+O5PyyeiNr8L26mKcSyGctcj8xW7CepYYvD2kfxmIpOkDr8ht4FJF2dGJEyV7+ItEoVSDpMMgCokcTwbWib/IByoYbvGcetz/1HHYVpMN1ZxuZ++6QvKnlHNH4ADdWugfHQ4NHSiq/61V5PecYkDDiD6d5bLnPWgJZLGZeVaCMyaeeZwuJ0NxRGVzQyHcOOqKLgPg/lj+02AubaOn9pIvoo0yuIW+OKPaFbTlMH/liyp7CC4NZcvZmp+nTIFGBmxXu6KbevbgRFONt5N8/hQeBrE/+XXNhw7lhIc9jRr/o0TQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NWcBPS+NdFV59l1vYprjrgyeJ/jXAe2/0+pT89nYmvw=;
 b=iZ8e8qpmGsyfCmin3yVuYq81588mpEMT4vBnkXidRzt8wvVVsAT690YptdXlB0EgJyAsWcN2Rk1h4UaqgSrYJuhGeFgXWXgTmr46gaBDEEGKQrQ6/tAopMQ1jAo3Eknt7CbE0yn7+1XrllM1hW0oHx/WjpKcBuMHPdUS1wXhdHdk3NulqGYODXcu8ZjkhgO1Eq8X0Q+59flumfDQxWWG9mNSrP5mMOYsofLkcBlbSRPzjXoriSorbql40p5YtthSGq8LkU9MMom5ZWEAZc8RHYzunEoyuK2wKNEvaZD3ynRusfgUpUfXRLABeJ9tuG7GqGLM5vimvw9BiVNVzLhpGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NWcBPS+NdFV59l1vYprjrgyeJ/jXAe2/0+pT89nYmvw=;
 b=VNa0/mCYyHt412ZzHJSiiskb4+EEeKo+OaWUnk5jjR2C5mJO5ScY7AlqHykcviN1mWagUZfwhef2ZH5yKpEESadcm4KQYnRVrGtbmsz+lFAG16dzzPgZaucxjjB4Gbvq8yaxh3NeqamZbDoEomUHaf1kSXRmi1JpUe45cKKBKDw=
Received: from DS5PR12MB378793.namprd12.prod.outlook.com (2603:10b6:8:47d::23)
 by SA3PR12MB8804.namprd12.prod.outlook.com (2603:10b6:806:31f::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Fri, 18 Dec
 2026 03:23:50 +0000
Received: from DS5PR12MB378793.namprd12.prod.outlook.com
 ([fe80::2c60:6a85:f9df:a873]) by DS5PR12MB378793.namprd12.prod.outlook.com
 ([fe80::2c60:6a85:f9df:a873%5]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 03:23:50 +0000
From: "Kamal, Asad" <Asad.Kamal@amd.com>
To: "Lazar, Lijo" <Lijo.Lazar@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: "Zhang, Hawking" <Hawking.Zhang@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Wang, Kevin" <Kevin.Wang@amd.com>
Subject: RE: [PATCH v2 1/2] drm/amd/pm: Use attribute group for pm sysfs
Thread-Topic: [PATCH v2 1/2] drm/amd/pm: Use attribute group for pm sysfs
Thread-Index: AQHdjgb69y3IcMbpikmMNRP+cVZjJrdiIfVw
Date: Fri, 18 Dec 2026 03:23:50 +0000
Message-ID: <DS5PR12MB378793F41D48A0EE898D4217988E5C2@DS5PR12MB378793.namprd12.prod.outlook.com>
References: <20261217091320.1860162-1-lijo.lazar@amd.com>
In-Reply-To: <20261217091320.1860162-1-lijo.lazar@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-18T03:22:26.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS5PR12MB378793:EE_|SA3PR12MB8804:EE_
x-ms-office365-filtering-correlation-id: 82c3e0ab-a98d-4cf5-637f-08df5cb655cc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|38070700021|22082099003|18002099003|10067099003|261021123027099003|261022075727099003|261021121427099003|261026121527099003|261022105027099003|261026140227099003|261009221227099003|261028144727099003|261009223027099003|261022113327099003|261102123227099003|11063799006|56012099006|3023799007;
x-microsoft-antispam-message-info: AGZKVu4C6gOYiLGPWcrPPdcT+Nt8kinZpjJ2gXwRJHb3pagtlWUhriGSiJfoCJlEwzX4Seu7oaRNY3O4je2S2ehPx1D6CN7G30v81VQEVZU+vNtRX7+AT0EeMG5vxpu/JbXUNNUTNB94gswruUov7kKwWebehNFdEieN9A9kSc+mdYQ2UeVBL9fqZwtB6xE4WXXdhMKnGudn20KNLIM2mVymHLtkez2nGt6ONG4LSq+C76PvIzJnYan/IyR8etSkSHHyCqHrLltJrorJVrQwwbLEN0ME9675XOwqmMbiv5iTB788aE4ua09qvV+kmQe9daTBc8Dp5kGFZiAPbhMckU6Pmj6MEufmlJWYjs4GEas/u8C1D9qrYJhhaWp6l5qc04LtI20+qTQoBZLnlaWF1QpIrmeTZ+dN677Dh+ou0Z5dVkZjzoyJFwwR2AjuO7mmNvoFqV3FzaKuYFYrsZRzwjFqjCrR7m2YfYpeJBJpx4n212o1qtLE4/xgywi6UGvhqq8MTYzowmn+gGzTArC7bm8oaijDXBv7slPWQDyYYh2SXpIOhI8AJMRRPaZFedD8pg1iWYSC0TYEyeve2vzU48ZcMPJLHiQJ35ID8JpvU09EhzCCbrzh7vp85vPHzUlkZqK3/oEJe+H7fCSCo7BZwu8Px7JbKxz7Xgf365twzr6Itzg56WGnVgCndPkgX2urEZDkXdQyFfUpkdLSqkEzAbzWm4DaWVZg89KnG5ZrMWM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:ja; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS5PR12MB378793.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(38070700021)(22082099003)(18002099003)(10067099003)(261021123027099003)(261022075727099003)(261021121427099003)(261026121527099003)(261022105027099003)(261026140227099003)(261009221227099003)(261028144727099003)(261009223027099003)(261022113327099003)(261102123227099003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-2022-jp?B?eGlVRC9WWUYzSjRWcW4vYndWV29mdWZhNU5XMlJXWVdnOWxZOTNwOVhy?=
 =?iso-2022-jp?B?SmF4ZzIzYk9sNVhoUUJEaXpueldTa3BtRjNmSnhoYjBuMXpieDc1aGlK?=
 =?iso-2022-jp?B?d1NDaHlzVm1pS1BubUZ6WXZQR0M2b1cydGNTK1YwNm1SeDB4RlAzbGhi?=
 =?iso-2022-jp?B?a2h1S25hc1o4V3lzKy9kWDFxZXBLTGo5Rkx5SlljRkhBRmlIbzkrd2lC?=
 =?iso-2022-jp?B?NTdyalhUVWhWOC9nZmpFTm5NNDN3QWJzdnZkSVZDMEllWjJCRlR4ak1N?=
 =?iso-2022-jp?B?Ym8ydWNsZytDSWVaS1VVYUU0VlRGaE1RMmU3UytoWGF3Tkhjby8vcmVK?=
 =?iso-2022-jp?B?bjV3Y3dEYmViVmt6ODdKQklvYy9RQ2dYWTN4VTdSdmNnekFFSmRLQVdw?=
 =?iso-2022-jp?B?QUhZYXJQL0xMZW50YjA4Wm5BSUNxcXVrL3Zpczh6M0laNFcvWjdOcXFw?=
 =?iso-2022-jp?B?eXJGckpwTUw4S29FUDE5U3pCdTJFdXhtVnFXN1YvL2pHbXE2bnd6WjhM?=
 =?iso-2022-jp?B?WmJGcWI2VXIrb3lPNHNYd0VsVVE5T01ldkF5T0FJUTh2WFMvdXArZDhL?=
 =?iso-2022-jp?B?ejh3d1JOOXZUOU8vbHI3QUk3eXFxak9tRWF2NS9yRklnVWk4dkZlazdq?=
 =?iso-2022-jp?B?b1VKd3ZQRWtGekZRUmZmMGM0dHFLd3JxcVFOWWxoSXg1czljSXpkZW8y?=
 =?iso-2022-jp?B?cmlJVXZxaGpiNVk1aUZjQzhzSG1jNm9hL0t3eVdOZmMvMVFVYmFpN2RH?=
 =?iso-2022-jp?B?c2d1ZHlZT2FMT0xlcTRRT2tBbUtoY3lYckhod3ZoRnl4R3ZqK05qS3RH?=
 =?iso-2022-jp?B?ZStGMTB2UE1GY3NqRmh1Y2I4QlJsSmNtdVlNTGNGRnNNZjR3OHNaaHE0?=
 =?iso-2022-jp?B?aWRFWVJLWGwwbjdrYzVIanRQUTBMN3ZTeFNyWUM2NFFCbWg0azNZYVVT?=
 =?iso-2022-jp?B?SDF4SkFEUE1pYi9NRDJJYzJZa3JrV1FnYW5STkFBSm9TNHIrOXAraUFS?=
 =?iso-2022-jp?B?cVc1NUh0RUYrRWhkR0p4K2JMczlTQ3UvYnlYc3VBQ004cW93c2dKN0M1?=
 =?iso-2022-jp?B?U1g3QnFFbkNESXBGZmdHK29uVlR4Mkl0RVI5cWFQWE9wL1dCTCsycFlj?=
 =?iso-2022-jp?B?eFh4Mk55UEJ5cUphY1doZkVhZWVxanhRY2hoZ1pwYVl1NWVzM1RSdmVu?=
 =?iso-2022-jp?B?SVIrU0N1cEd1Uk1VTHdaRFdpTjBHRW40Ni9vSU44SzhUL0hJMXRBbWx6?=
 =?iso-2022-jp?B?RlRCZXgrS1NwUCtSZGwxY3ZIYlR5QkhtOVdtTVJSNmlaWk42aFY1QVNs?=
 =?iso-2022-jp?B?YWo0Q1lrQUlWbDFZTkhoR2MwRjFBam9adEQxem03MzEzdTBxV3I2ckww?=
 =?iso-2022-jp?B?OFIvTVBqQnNCWFZJMG9KSzUwVlpFRjVGbHpwbmx4WEc5TFovTGFMNVFp?=
 =?iso-2022-jp?B?VWZQWENsQjIwQXFDSnR3Vkl2NkpMUi9OSWJMbEhaVHk1Z0J0dVRheHo1?=
 =?iso-2022-jp?B?Qm9HdkYyZ1NNdTJSVFRXWXZ6Wmdocmk2K0d6V29hY1dZMWNYWDF4WnFh?=
 =?iso-2022-jp?B?bzZLLzVrTFNuS0hrWFZxRlpkd3I2Rms4QTlzeDJLSmFvY1gzNEVxbTND?=
 =?iso-2022-jp?B?a1FjQ2ZKZG5HdXBiNW5iZ0ZMZm9JYjYxVnNsd2ZGZzBKV3g2QXRQeitH?=
 =?iso-2022-jp?B?TXVSa2N6TXF3MTNLbTJzNUJkcmc0OUhSMDRzUDlMVUhmd1JETU1RVk9X?=
 =?iso-2022-jp?B?cGhFTzMrVkxwcW1nb3VDM3BhYTgxNDFHWGN6OEV5MGRiblFOcTlodVJo?=
 =?iso-2022-jp?B?S0gzMExmSHE5YlFYMktyZExEdlhqaHVsT3hXZU9kalZQblptM2MyYkxO?=
 =?iso-2022-jp?B?bUxUNEt4SUtPMzRuVWNmVHhJZXd3eXFoUmp3Q2hoT0poQnNoWmpGSnlI?=
 =?iso-2022-jp?B?U3RKM2tZb2dKZzZyZlBHVU8vUmNraVR5dmlNZWxmbGM0Ri92TDFiKzNy?=
 =?iso-2022-jp?B?RTFxRGxCL291Kys5bzViQ0NvcUxGUnRGSnNxRU9NWkU5QnhueUFVc1pD?=
 =?iso-2022-jp?B?b0lmeUlWdGdCNXVSSWlqWENUUWVaR3lGL2dBMyswYmR6NG1FR0MxMXZD?=
 =?iso-2022-jp?B?N1pqUUk1RFRKMDYyZytVL0hjK0E1elVKcmw3b3BSMU85K2tjY3pncmtu?=
 =?iso-2022-jp?B?N1JhQURHQ3VIMFNaT2txcjFyMThPZFlXTC8wWFVMQkxITkFjTnQ2MFpK?=
 =?iso-2022-jp?B?ZTJpaFFWRjIraTJIbFV4UVVUQ2ZGU25vMEFXaFBmWE5odXJrWWcxQTFL?=
 =?iso-2022-jp?B?RGdGdWk5QnY0azdYVFduc0k0ZEQ2OGtYWDUrUEJkWGZObzE0L2pMWEtF?=
 =?iso-2022-jp?B?N1ZuWnEvVmROMzM1WGdGUXYxelJUeWxIak9iSjA2QUxRVGNlTmVaRndX?=
 =?iso-2022-jp?B?TVlyQ3FFWnZuZE9OenVRL2k4K1RvMVV0dzZ3MFQ3aEpwN3ZGQktvYXVj?=
 =?iso-2022-jp?B?eDZXSUlM?=
Content-Type: text/plain; charset="iso-2022-jp"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB378793.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 82c3e0ab-a98d-4cf5-637f-08df5cb655cc
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 03:23:50.3019 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3kws5VBxynfVmRNrx3rrP5+ApxzCAXc3N0XvsB4E9Rtft0BiWbqSLymb9blY6jJYXx3ZdKeS7DIdbEZEZ6fERg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB8804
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

Minor nit in in commit message
"For per-device visibility and mode are updated=1B$B!D=1B(B" =1B$B"*=1B(B "=
Per-device visibility and mode are updated through the group's is_visible c=
allback without modifying the shared attribute."

With or without that

Series is

Reviewed-by: Asad Kamal <asad.kamal@amd.com>

Thanks & Regards
Asad


-----Original Message-----
From: Lazar, Lijo <Lijo.Lazar@amd.com>
Sent: Thursday, December 17, 2026 2:43 PM
To: amd-gfx@lists.freedesktop.org
Cc: Zhang, Hawking <Hawking.Zhang@amd.com>; Deucher, Alexander <Alexander.D=
eucher@amd.com>; Kamal, Asad <Asad.Kamal@amd.com>; Wang, Kevin <Kevin.Wang@=
amd.com>
Subject: [PATCH v2 1/2] drm/amd/pm: Use attribute group for pm sysfs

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

