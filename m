Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A05D606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 08:39:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Dx0Rx1Qj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF90A11289C;
	Thu, 10 Dec 2026 08:39:31 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013057.outbound.protection.outlook.com
 [40.107.201.57])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 709951128B9;
 Thu, 10 Dec 2026 08:39:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NPvKoi4LLPTlPU+aqeQQkOZ/TYbPN6NWSyGO0tPxugA75zv8cUPVCgYHptMJ6njMmDuVd7jlSuDJqoZI8CJf5VHkmCE4YtlG8q6ebwZYVopMCgjWzyLCaBFvm/a8wIVdaLD7Qu3BFX6g9wC0LZ2wjVy6z52p/WS36SayqJH/1EiymyepG0fii0HhpTcNdu29Rfc+pKpbDDjnP5G+97pkq39MosP+wzzr/1vVMPWd73QA4cEi9iLOanvg1XsYuTgVC7mCS30FpfnubFR4NAxDNfWB3PbIkZu9WDgzXRQDh1Mecs4R5CUFb1tE5H3j8TcEww5bMsBD5KQeB+ybAK7+ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I6xL30xBXJn/UY5a6lz1v9Gv/9SQEL8XXmdQGx+2a8I=;
 b=FBdUjWsSYWr2kqvH9A8TCJHpZFtdQOxMNknyyiFwEQs7Sk/9/rmdaUAFX1zf5k9ozl/DDdaXWbLSh542u8nP1e8stZI8jdrQTyAcSnZLIHoEDtGKlICnPv+5J3mw8WF/bQaUpUx2zi7ZkoRpVXi1SFrZ3ca5gamdRLRR+g6D//YTXNuiEcKJsIsnML0UThctWhtSxHAUBwVAc6QvaLOqdP+ya3yM/qORIcjeehpRtylgQ2p7Lv/0YxTuNzRkX5jb1ndFMnIFJsI9DIjThSraV2s5OOjV2rtef/Chfcsy8s19ymnT3Hp4HC6x/mgQp7lk5LGLwRukUhnMyOavUQQEag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=I6xL30xBXJn/UY5a6lz1v9Gv/9SQEL8XXmdQGx+2a8I=;
 b=Dx0Rx1QjfvGTCk/Uz13rGI/h3uVQEqhf4yfbkQ0AexfQxDx/IjyitlyV/adOkGJoAX4xTjtmbdaCFrCFnJPdUuQtv0m62vUMziXo87kF0veuePG1skGIrBQ9ygbilYzDFuR9bJjGV+ViZlnEhjOwcAHN4WGzzrLkhm+oV5+L2h4=
Received: from BL1PR12MB5302.namprd12.prod.outlook.com (2603:10b6:208:31d::13)
 by CC6PR12MB388577.namprd12.prod.outlook.com (2603:10b6:170:20b::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 08:39:21 +0000
Received: from BL1PR12MB5302.namprd12.prod.outlook.com
 ([fe80::8c78:e3cc:4ac2:d029]) by BL1PR12MB5302.namprd12.prod.outlook.com
 ([fe80::8c78:e3cc:4ac2:d029%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 08:39:21 +0000
From: "Deng, Emily" <Emily.Deng@amd.com>
To: Sang-Heon Jeon <ekffu200098@gmail.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>, "Zhang,
 Bokun" <Bokun.Zhang@amd.com>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "Liu, Monk" <Monk.Liu@amd.com>
Subject: RE: [PATCH] drm/amdgpu: fix wrong unit of vf2pf_work delay
Thread-Topic: [PATCH] drm/amdgpu: fix wrong unit of vf2pf_work delay
Thread-Index: AQHde+97riSLg8KslE+m94f0X8fFHLdWCrZw
Date: Thu, 10 Dec 2026 08:39:20 +0000
Message-ID: <BL1PR12MB53020D9E058572AA8183A0BC8F542@BL1PR12MB5302.namprd12.prod.outlook.com>
References: <20261123175513.2144018-1-ekffu200098@gmail.com>
In-Reply-To: <20261123175513.2144018-1-ekffu200098@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-10T08:34:37.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR12MB5302:EE_|CC6PR12MB388577:EE_
x-ms-office365-filtering-correlation-id: 56085d06-6fa5-446f-c2f0-08df56991635
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|10070799003|376014|366016|23010399003|1800799024|56012099006|18002099003|11063799006|22082099003|10067099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261102123227099003|261021123027099003|38070700021;
x-microsoft-antispam-message-info: 1bQqQp4ETvNUYJP866Aa+0pJmH7KzKa2ksxJ49xgTPQHpqso2xskgI6yy7g43ZSZnVlMFIFkYpBN233xUGUg1UX9ZDLGXiD8nAUyW+P7tXy/BRydZLM8R1wbKrN+N0GVNp0QmrAtjLaVW+IYd1FKTCU8EbDsPE44yDBqc0NVDoQndJS0D+lfjz2t2w+rmYEeOoBPENBRmpaa/64CDt5gumUHC1D0N1xTYF6HEPBYjGZnranKfOG3c3WHyAYForTwSc3AUwmbQ15yJ9Gs0G950mPWGqapy0/e3ZR6AbrCv1Ckhew6ad0inb8Eon+AAzHXE7UvDYzfGvPeIdUqK2uPvoXWd8acwiFVaPSxpCMwjqlCmjLsLPqylaCo2ZFPBTJ5BGITJjOkGmaVT7byM4wGxvu7rEF0inY2l/STCkObdnFCZn+V9gOZEbtZ8iggjgtCHP/Oyl+4f2uO7/pLDCG2qCi1SiNcMeJKdvzZ4p1Y2+WI/L2g44fTntyxGsT03J5AyBF+cRvhlmfZm2IH4IA/6J53KR/4C/cIAaMpPlPB9T1nOqAh+Pn+enU+wmEk5OhmGmWUNHgVHKiDW/Zilydoy8KoQOYlEPkcDQtEFnKRpmzKfsX0U+1oyoTndzzPZJV5EO8ClzkfIJ5Xr361Nc7Ntszj7GPavLrpwIdHIUficI/m7F6qySy7KNjBKkU52+BC0INcRU4mWRb9bHRo5jq+7aJgMzgagcediePLCCaMSNQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BL1PR12MB5302.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(376014)(366016)(23010399003)(1800799024)(56012099006)(18002099003)(11063799006)(22082099003)(10067099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261102123227099003)(261021123027099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?KigmG8uj59/W3OpTfmoKP/ydopJYuaWcjXtS9g4OCpFc8svs7jt2YmHYLU7o?=
 =?us-ascii?Q?ScxJh673ajfLjYkkMuZ9xBLwQNoZR7eH7iRwlRd8XGGHSi2WOvURApi7LRmM?=
 =?us-ascii?Q?4WqKwh6tdbJfw+vV2AK/sp1V6NLNcIlaIYqCTJ+qZBlPp1VdPY4WJCVu3tZe?=
 =?us-ascii?Q?gpLs/4o0LlHMk5XYL4DtVC0jpKv3vEMhoP6SCEnXdNiSHGm7HooweFPZFnVh?=
 =?us-ascii?Q?uDcM0yL5AMI/gn59qi90BunAPUpnKlKoqkqBUQb9dKo84mNKHqK71OgSgNli?=
 =?us-ascii?Q?K3Ea2Bf95xD1qRtjnvxDOA3+z6JA6AnB5dq2GVIlV6EmEWl8ELwBmUUY5AXa?=
 =?us-ascii?Q?/c47nzTe4lEXjXleapFJTFm68KsnA8Q29zNQBSGX4a8IKkuxO3YCXjME6kUJ?=
 =?us-ascii?Q?329RGwJeOPt9P8qbafoV5O9jEgeIjNz9KnGKTjqMudFcOphAwmFAcr0rO0MO?=
 =?us-ascii?Q?HTFZjS7NQogNoltDZo/FdvAUxADduufJZD9JLBbXrCkfiP/P8f6cAVbmoCeu?=
 =?us-ascii?Q?YKYmQ/9l6WwTK6JC5P7p/jNc23wz8TXfGkKOxiO2awQJrBSsbf+JJyLMEMIT?=
 =?us-ascii?Q?o/m8xvVP6FxGWt0rPKTgZV0qGFtsOyzZit33YVciuqezRYxXu0i9N/9H1tYt?=
 =?us-ascii?Q?eR48jLSYbu4UrmvAhNMmkN5rNqo4ueU3OjP0Nuy/vNhzx6xovLdviuY2dz1H?=
 =?us-ascii?Q?siyADkmeYlFrdbvbTWoVMMYVqxLO9v6Uka7S/6q1dNpx1Y5CK9jeMkpQA9J7?=
 =?us-ascii?Q?dR8slAbTMMzOBYkGoDJsj9dPnktuXMMS8hAnpKqJ82tdme+vREKlS3nVQdU3?=
 =?us-ascii?Q?7sM5IQjWN0Dy8U5USoX8aQdaooUtHlqnyDhfEr4E3EQC6URVAJXdjI8C8Sf1?=
 =?us-ascii?Q?y0Lj0wpoYMz0mczDFwpQC0BjhYje+lqUz2yL9JMn1r1DxcdWhi2TGPIvpTpP?=
 =?us-ascii?Q?Kqk2rvy3cmfWZB7qYWvJ1QBDuvY6r7oyV2NUt5PXUHYWbc3Tw9zQGq5a/GrA?=
 =?us-ascii?Q?nHtjRbtHL9nX8QhK1FKJuqQmRkayazJ/3Xs6i8LpdtOfLOZFUHm6rg7Fx8Yn?=
 =?us-ascii?Q?8zS6bbw2HunOVkeJX3Bj3mxUJbGuRlaZo2jOE/nR/ezzWQ3HyudduXRyMpEM?=
 =?us-ascii?Q?66pW1j+sGehLmxUoKCPNBhGGdNZV9oOXJFI1s5v7fXUAUPrTzdByWsjmU7WP?=
 =?us-ascii?Q?i/0+GpIUTfu8XsW2cHneUn+tCY+0QHQ6IjZcZufMKrIOWJ0kvYXwBhD7zjrd?=
 =?us-ascii?Q?9OVrQfjcxgRgHmMBb/MGENRY8IVoe9CzPrZNndfEvJAKI2Aga4VPKA1TD74k?=
 =?us-ascii?Q?vYBoFTMzqihsEzchPhpDEm2WBX1kQTDnBoFvF9On+EYW+qqeIXfpZfyBQq54?=
 =?us-ascii?Q?hj7bJaLPRGxoIb4WX3NEuqHs71+rcUF52PBt0cz4/JFEhwuDytzLOJylE6Gs?=
 =?us-ascii?Q?B1tOmcDTmuCSc/Rmpa/dF4m3vsP094/yXgVS1dpY2GaNFINvzPv/c0BcD9+0?=
 =?us-ascii?Q?XNVPFzBjU9LRaVj2pIiYK0ofGr+Zu7eh0LrMhD6v6o/3/v7o2wHx9Aya+uMD?=
 =?us-ascii?Q?8hlbPHwb0x72q301q/bogPy5ca64CCL6Y4LGxd+IC5p/GDGlzZ5PjFPiuJbt?=
 =?us-ascii?Q?wAcXOT58BwClPEIWnQwfgtXjMM3zPYsX4TI7MLx/u3IKVBxgsd550cjVJmfS?=
 =?us-ascii?Q?ujbtzjvTajJK34R+3DL+hRQdUCgomdDMSNI07APn/cl3/bSM266GB4nl3KuQ?=
 =?us-ascii?Q?K5ctgnGBlqdS2mJErz9hTwj3IIKv7/tesm9qgtrJUb60VfuzMHTe?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5302.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 56085d06-6fa5-446f-c2f0-08df56991635
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 08:39:21.1515 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Yvf6XFQPL1dlJCTz+aCcd4nzT8P3N2i+BZ1uihC8TiVUsya0j8K0Q8V06XZny7aH
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR12MB388577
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

Reviewed-by: Emily Deng <Emily.Deng@amd.com>

Emily Deng
Best Wishes

>-----Original Message-----
>From: amd-gfx <amd-gfx-bounces@lists.freedesktop.org> On Behalf Of Sang-He=
on
>Jeon
>Sent: Tuesday, November 24, 2026 1:55 AM
>To: Deucher, Alexander <Alexander.Deucher@amd.com>; Koenig, Christian
><Christian.Koenig@amd.com>; David Airlie <airlied@gmail.com>; Simona Vette=
r
><simona@ffwll.ch>
>Cc: amd-gfx@lists.freedesktop.org; Zhang, Bokun <Bokun.Zhang@amd.com>; dri=
-
>devel@lists.freedesktop.org; Liu, Monk <Monk.Liu@amd.com>
>Subject: [PATCH] drm/amdgpu: fix wrong unit of vf2pf_work delay
>
>[Some people who received this message don't often get email from
>ekffu200098@gmail.com. Learn why this is important at
>https://aka.ms/LearnAboutSenderIdentification ]
>
>The delay of schedule_delayed_work() is in jiffies. But
>amdgpu_virt_update_vf2pf_work_item() reschedules vf2pf_work with
>vf2pf_update_interval_ms without converting it, so the interval is in mill=
iseconds only if
>HZ is 1000.
>
>So use msecs_to_jiffies() when rescheduling.
>
>Fixes: 519b8b76f0b6 ("drm/amdgpu: Implement new guest side VF2PF message
>transaction (v2)")
>Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
>---
>I don't have a test environment, so this patch is compile tested only.
>
> drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c | 3 ++-
> 1 file changed, 2 insertions(+), 1 deletion(-)
>
>diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
>b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
>index 915e2a069baf..f93d5df51528 100644
>--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
>+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
>@@ -797,7 +797,8 @@ static void amdgpu_virt_update_vf2pf_work_item(struct
>work_struct *work)
>        amdgpu_virt_write_vf2pf_data(adev);
>
> out:
>-       schedule_delayed_work(&(adev->virt.vf2pf_work), adev-
>>virt.vf2pf_update_interval_ms);
>+       schedule_delayed_work(&(adev->virt.vf2pf_work),
>+
>+ msecs_to_jiffies(adev->virt.vf2pf_update_interval_ms));
> }
>
> static int amdgpu_virt_read_exchange_data_from_mem(struct amdgpu_device *=
adev,
>uint32_t *pfvf_data)
>
>base-commit: 8dd68a79583aaf6df6fe4feea3ee9e9f26b02993
>--
>2.53.0

