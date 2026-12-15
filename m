Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E7C606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 15:50:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NRY8m/2o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7545B112086;
	Tue, 15 Dec 2026 15:50:45 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012022.outbound.protection.outlook.com [52.101.43.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B95C4112086
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 15:50:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TC/AXs/IhJ85mEjgED9mDbQTQBs0qujejrbBoFUPmNtsuxrY1H+bNV3eqaCeWp7Yy7W/37z+sNfqES1AJegCeo3zpC26Rk5tDbXAs7GTgNL2xxcvNCxiLXGi5haQ4guZa2LuStrCN+mWCFuXhE5L+w9Gy7oJA/bxVZw1vz5txYwI9LPH+wwJEiz45PY/uMRq8Ejk3VGnU41sTaUKbCJxGA+taHAScxg0rDMHggfD3IZ2UxTM5fo6Hkk1cu6x23lqk4qL85o3bOCrJVPWgz/aXWpM0Xgdd/2778hWDU7IBmhN+8HXpcB6rQfeTm6WyrWKZ6QF7VJN3HmU8ztIzxQgKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CMo1Zj4YW1RLIWavsBy12fDYb7vQVoBHUkbERKsbcpc=;
 b=r/irrf+166gnFsSb4dRjKmlg5k4mOMxCRDZd+AVWjf432QdTgn5RXjQlH28byDCPOtljSxwUPHmzqDZBlmNMcpoo5Onww4kIp1wvRtYadZVGA5GBkuHl5kzrR0eKwaxqXYUBx24dfulwLlaN581Kw2mB+wGyI3pD44cEeOR8VUegCrhR2kxoINLzWSpsCDPSVsuAIMsrexQjslTHuxPWWO1L2dThSKsNlezeDY5JrRodruKJHGKcpHRlgBFMpTLLkV9tQiWIbfFiLPsQ0omElHGnSK+ePKdB4MbGD4+CTVCbshVMSLzbzfCNl2OCreupXGM7k8jsLF6c35HxvA5tZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CMo1Zj4YW1RLIWavsBy12fDYb7vQVoBHUkbERKsbcpc=;
 b=NRY8m/2o1XYUNdxcfb4N5Y++ulO1ydFuRDvokaoXtdFtXxhg+9rbaehaPRTBd+R12lsWrafzeN659BK6vv4XUhrTNXZQAJ2nK5wbqYymXtr/rsUTFZik5+uSiQFOPD8RfNYtlNSreUhhmSVQ6jVr/x3pJVfYSpazzT2+MU/vYnc=
Received: from SAWPR12MB999316.namprd12.prod.outlook.com
 (2603:10b6:806:55f::7) by PH7PR12MB5807.namprd12.prod.outlook.com
 (2603:10b6:510:1d3::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 15:50:30 +0000
Received: from SAWPR12MB999316.namprd12.prod.outlook.com
 ([fe80::8f6b:daf:bb2:8133]) by SAWPR12MB999316.namprd12.prod.outlook.com
 ([fe80::8f6b:daf:bb2:8133%6]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 15:50:29 +0000
From: "Shetaia, Amir" <Amir.Shetaia@amd.com>
To: "Koenig, Christian" <Christian.Koenig@amd.com>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Kuehling, Felix" <Felix.Kuehling@amd.com>, "Kasiviswanathan, Harish"
 <Harish.Kasiviswanathan@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>
Subject: RE: [PATCH] drm/amdkfd: clear freed mappings before restarting KFD
 queues
Thread-Topic: [PATCH] drm/amdkfd: clear freed mappings before restarting KFD
 queues
Thread-Index: AQHdi7ibDVc5b+dbSUyOMu/bNDAOsLdeQJOk
Date: Tue, 15 Dec 2026 15:50:29 +0000
Message-ID: <SAWPR12MB999316545A173913A2FE44E530875F2@SAWPR12MB999316.namprd12.prod.outlook.com>
References: <20261211214811.3219956-1-amir.shetaia@amd.com>
 <6e0f2526-b14a-4caf-b7bc-ae88dd1015fb@amd.com>
In-Reply-To: <6e0f2526-b14a-4caf-b7bc-ae88dd1015fb@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SAWPR12MB999316:EE_|PH7PR12MB5807:EE_
x-ms-office365-filtering-correlation-id: 315fba0e-72cb-46da-dbf2-08df5ac32512
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|38070700021|10067099003|261021121427099003|261026140227099003|261022105027099003|261026121527099003|261009223027099003|261028144727099003|261021123027099003|261102123227099003|6133799003|4143699003|56012099006|11063799006|8096899003;
x-microsoft-antispam-message-info: F1ZKvR5+HdPV+h7qnvICry1RtfGF990XRQ0c0aRQno6RGiTF75gwFHca4UORjPouJNKSb4effr2o0/Giz7oBTQU1LkjVpb6LoM8HKmQGW6KYsBpXIC4z77+zVjoJpa6ZUiTWYJpoxKSk0KYTsIIbqlvx/yWcymqsz5dOIY3coxeQ/R8+qZeGXB+Evv8CXZP8HR6vSWyZq5nzRaNZ85+Neoe9whZqoOwnILECYKj9u7Xylg1FD2wwnzt0YXOAa8BePthqDvqorarKMIQDjGEoW++RGGA4chH6XWDKnVUBJ9VH3drWQKq/GOdzLe6fzAyzW+7wCxPZ4nD+LuY77RFLQU2k9fDJdFnienvOaSf0TBPnKKxBaPg3jlqRCAUoVRCAO5l/Xtln1VpaZlnEJGqgq9X6Se7lNRJKDeBkGkvmRs0RC3d1g9grqdmU77cJr5NXZtoAs/YU9/OGzArizp1yMiSDOhTFx603qN2o13ijWDyfLVP9jGBMDbN3dOhfauZllffmXvL4g/05WUdMltBNwhNT+GrLOFlIwzXkGABtDfslN6iS22Eo79t5UcRRNbnBWeUqSl2jf/Znosb15IlHR7aeAyv78066I696+ucKwpNVjZMfv4mymvxgfLHyr9fblbYTC4FU/+Qk/Rbb6Lbc+z7oAw9/5vpH6zuyFzUOdXfCRnKUtur9AKZUz/bjF+uwM1zoO7nd6+2+3l1YJDc5SVgTnkYfyrIwok5ovedTUHQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SAWPR12MB999316.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261026140227099003)(261022105027099003)(261026121527099003)(261009223027099003)(261028144727099003)(261021123027099003)(261102123227099003)(6133799003)(4143699003)(56012099006)(11063799006)(8096899003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?5u4fjpbP04QRxT94ZtH9Tah/qy+Y1hQluW/7uJHgU8MVr36luSThvphj6Cal?=
 =?us-ascii?Q?MBlgdN+q7I9ddR9BW8o1mBxHdlrFp6YYFdyEfataO9xhwS05WBJsUUCmj5M1?=
 =?us-ascii?Q?1bj3rW1gE6RYB4b/qHu6yIqCf2Unta3pp53qAetB7J87upY31C1cSjEfBWJF?=
 =?us-ascii?Q?OOidfalIO2V00DVzb/bL0BiKQ2P5oe0duyk1wPFXJ47GWtLxFoBCdpjTA4hu?=
 =?us-ascii?Q?WUUwSY7zdpGP2CuDSmkpeSDpVh4OMpTlWNZsAuctOYQJkXVZq0dUH91jiE85?=
 =?us-ascii?Q?Ti9NpXHn8kPrZf1d2VcPOq3fZsUEyZkpQWIGWZ99Xp5P0JvYWbUvmfmJMjVI?=
 =?us-ascii?Q?05NBG9LzA23UvRxReoOsejX9SPem6K0KcvjCx67YQYVHcp6gh5itkPiixy/7?=
 =?us-ascii?Q?Wtr3L0JgoMzJUTqmCLu58SdekS8tGj61N2LXZGGzWLpaHJDbJ+BeZnGgLt/O?=
 =?us-ascii?Q?m5krl3bPVDgovTk5+VPdan8BeIZ/HB7Dz6m77Yzp7E/FxusKx/wepeW7gHNE?=
 =?us-ascii?Q?t+DC7o2ZKpSlb4RH5zKv2CzNvdeXZoE42owQtxZoJOB5/yQP4p5j85SrPaB3?=
 =?us-ascii?Q?29teRyF6KJSXd7r08sGlLy/4haI4cDQa12wDaO7teXZwaaZ9PTHRiVQt1w06?=
 =?us-ascii?Q?dDhi9KglfiZMu1lkOfc9phbBkbiZfRLvgctJDInTHWiZqjNjSMnN5Zk9P373?=
 =?us-ascii?Q?m3iuuZxAo7h88TBt1kB7I2GBq6T3hMIBa0QAKJsHC+VxZMHnkjMRmy4KUqut?=
 =?us-ascii?Q?Jp+yOBwDOici0FQBbmIEI1pyv2n71rvBbgsTXZWMSdbO9/uaTFw5TqqsLoFW?=
 =?us-ascii?Q?rCstNBPe6r9QVhJ1Fep4ZRprDZO4r0r+KJdogQCLLsVqaKWN3Umyu20UkYwl?=
 =?us-ascii?Q?I8eLGwLtWaNhLUiwiZAyXO9qzezeqAEGLTW6Hb1rGGyBJwnzrFvvehyhfxqU?=
 =?us-ascii?Q?OXxhVVYIYaGgCwMtGxv9zbOU4IvadhsTSFYWBebymMqabK1vga65kRXuQ1D8?=
 =?us-ascii?Q?n3qiPIcXCvQgeN9GQDOmHbPOd5jtXZy6W+uPaZ5k3bGe+sysChQxuPHiC1k3?=
 =?us-ascii?Q?ulTOFvafJlAZM+HkLS56WP0G+MlUIemXs8aLN1GT0WzzoDTnPXkIir7abPFS?=
 =?us-ascii?Q?GeIy1Nf1Mp+eOEUetkLY9iCSg0k9VP2xQua73uz1JUP2jvI7U2xE3a7aIVCp?=
 =?us-ascii?Q?MmvztCPw5NrlulVOfNK4aTYSONnb5+skbRKsNlVp4PujOH10/Lqtq/i6LcuQ?=
 =?us-ascii?Q?5dRZeaHhbVHPbaz4FkXm0ckLCXu639y482TvvrAxuN/AywdKTt6XJ7L/a1c8?=
 =?us-ascii?Q?J2u5tnixM9GZ8y7orGoSjM7fSerSOjHpmODYCvKuy4HABelI1o8+IebSwIBP?=
 =?us-ascii?Q?34XeZq/L7A0Gj0aRQa5AgVR+EODlFJH6/3n+OHhAj50gz05qOEa9SsLuRyfS?=
 =?us-ascii?Q?JrkgKSbqa7aOq+bWw5qZk9TGeYI+jqs48CZ0B6LmcKlvVO1GqlfZSjc1FFJH?=
 =?us-ascii?Q?1xsP/iJ/sMhMs2uDXK1ik+3vY6fG5KF38kw2zEXFKB0vQsKkAZhx7oKs1fni?=
 =?us-ascii?Q?6up4ii9jPpRFMvQBw42M7Sm6BAaA+KeijhsW8why5XoiKr6Jpe1XhSCQg2Wc?=
 =?us-ascii?Q?047TvmZHNeAKDeqXPgrF6lzhSAkKjjg2gEkR5C496F7v4w+EQ8TQZl8XW0OH?=
 =?us-ascii?Q?gcrjpy7bsGoQJ6RVYT8obYUmyn0wr3kONO0yLIedTQMRuQbv?=
Content-Type: multipart/alternative;
 boundary="_000_SAWPR12MB999316545A173913A2FE44E530875F2SAWPR12MB999316_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999316.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 315fba0e-72cb-46da-dbf2-08df5ac32512
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 15:50:29.6891 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +8AjfS75zqUhXUlTjwy6OdCsswosg/Kp2r1OVp44oVlK3RGBXNEESOKZIsUBJxS9jWpiUkeOv6lq6oIKhgIM2g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5807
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_SAWPR12MB999316545A173913A2FE44E530875F2SAWPR12MB999316_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Thanks Christian. v3 folds the clear into process_validate_vms() and drops =
the amdgpu_vm_clear_freed() change. I've also sent a small patch adding a c=
omment there.

________________________________________ From: Koenig, Christian Sent: Mond=
ay, 14 December 2026 10:48:09 To: Shetaia, Amir; amd-gfx@lists.freedesktop.=
org Cc: Kuehling, Felix; Kasiviswanathan, Harish; Deucher, Alexander Subjec=
t: Re: [PATCH] drm/amdkfd: clear freed mappings before restarting KFD queue=
s On 12/11/26 22:48, Amir Shetaia wrote: > Mappings removed with AMDGPU_VM_=
DELAY_UPDATE stay on vm->freed with > valid PTEs until amdgpu_vm_clear_free=
d() runs. Command submission does > that before every job, but KFD user que=
ues don't go through CS and > neither KFD restore path flushes vm->freed, s=
o after an eviction the > queues can come back with PTEs for ranges that ar=
e no longer mapped. > > Clear freed mappings in validate_invalid_user_pages=
() and > amdgpu_amdkfd_gpuvm_restore_process_bos() after the VMs are valida=
ted > and before PTEs are updated, and in amdgpu_amdkfd_gpuvm_map_memory_to=
_gpu() > before a new mapping is written, so a later clear can't wipe it. >=
 > Also keep a mapping on vm->freed when amdgpu_vm_clear_freed() fails to >=
 update its PTEs instead of freeing it, so a retry still clears them. > > F=
ixes: a46a2cd103a8 ("drm/amdgpu: Add GPUVM memory management functions for =
KFD") > Fixes: 5ae0283e831a ("drm/amdgpu: Add userptr support for KFD") > S=
igned-off-by: Amir Shetaia Good catch, a few comments below. > > --- > .../=
gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c | 34 +++++++++++++++++++ > drivers=
/gpu/drm/amd/amdgpu/amdgpu_vm.c | 4 ++- > 2 files changed, 37 insertions(+)=
, 1 deletion(-) > > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_g=
puvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c > index a5d1d83ee=
5d3..6519251cbcd1 100644 > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_g=
puvm.c > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c > @@ -1364,=
6 +1364,25 @@ static int process_validate_vms(struct amdkfd_process_info *p=
rocess_info, > return 0; > } > > +/* Mappings removed with AMDGPU_VM_DELAY_=
UPDATE keep valid PTEs until cleared. > + * CS clears them, KFD queues have=
 no CS, so do it before they restart. > + */ > +static int process_clear_fr=
eed(struct amdkfd_process_info *process_info) > +{ > + struct amdgpu_vm *pe=
er_vm; > + int ret; > + > + list_for_each_entry(peer_vm, &process_info->vm_=
list_head, > + vm_list_node) { That most likely doesn't need to be a separa=
te loop. > + ret =3D amdgpu_vm_clear_freed(amdgpu_ttm_adev(peer_vm->root.bo=
->tbo.bdev), > + peer_vm, &peer_vm->last_update); > + if (ret) > + return r=
et; > + } > + > + return 0; > +} > + ... > diff --git a/drivers/gpu/drm/amd=
/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c > index 47cde5=
459469..dc8476408e9a 100644 > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c =
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c > @@ -1606,11 +1606,13 @@ in=
t amdgpu_vm_clear_freed(struct amdgpu_device *adev, > r =3D amdgpu_vm_updat=
e_range(adev, vm, false, false, true, false, > &sync, mapping->start, mappi=
ng->last, > 0, 0, 0, NULL, NULL, &f); > - amdgpu_vm_free_mapping(adev, vm, =
mapping, f); > if (r) { > + /* PTEs may still be valid, keep the mapping fo=
r a retry */ > + list_add(&mapping->list, &vm->freed); > dma_fence_put(f); =
> goto error_free; > } > + amdgpu_vm_free_mapping(adev, vm, mapping, f); I'=
ve rejected that change multiple times now, we seriously need a comment her=
e and/or change the code to make that more clear. amdgpu_vm_update_range() =
on a freed range can only fail with -ENODEV. The only other possibility is =
that we failed to allocate IBs and that is such a hard failure that the VM =
is unusable after that. In either way it doesn't make sense to keep the fre=
ed mapping around. Regards, Christian. > } > > if (fence && f) {

--_000_SAWPR12MB999316545A173913A2FE44E530875F2SAWPR12MB999316_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
</head>
<body>
<p>Thanks Christian. v3 folds the clear into process_validate_vms() and dro=
ps the amdgpu_vm_clear_freed() change. I've also sent a small patch adding =
a comment there.</p>
________________________________________ From: Koenig, Christian <Christian=
.Koenig@amd.com>
Sent: Monday, 14 December 2026 10:48:09 To: Shetaia, Amir; amd-gfx@lists.fr=
eedesktop.org Cc: Kuehling, Felix; Kasiviswanathan, Harish; Deucher, Alexan=
der Subject: Re: [PATCH] drm/amdkfd: clear freed mappings before restarting=
 KFD queues On 12/11/26 22:48, Amir
 Shetaia wrote: &gt; Mappings removed with AMDGPU_VM_DELAY_UPDATE stay on v=
m-&gt;freed with &gt; valid PTEs until amdgpu_vm_clear_freed() runs. Comman=
d submission does &gt; that before every job, but KFD user queues don't go =
through CS and &gt; neither KFD restore path flushes
 vm-&gt;freed, so after an eviction the &gt; queues can come back with PTEs=
 for ranges that are no longer mapped. &gt; &gt; Clear freed mappings in va=
lidate_invalid_user_pages() and &gt; amdgpu_amdkfd_gpuvm_restore_process_bo=
s() after the VMs are validated &gt; and before PTEs
 are updated, and in amdgpu_amdkfd_gpuvm_map_memory_to_gpu() &gt; before a =
new mapping is written, so a later clear can't wipe it. &gt; &gt; Also keep=
 a mapping on vm-&gt;freed when amdgpu_vm_clear_freed() fails to &gt; updat=
e its PTEs instead of freeing it, so a retry still
 clears them. &gt; &gt; Fixes: a46a2cd103a8 (&quot;drm/amdgpu: Add GPUVM me=
mory management functions for KFD&quot;) &gt; Fixes: 5ae0283e831a (&quot;dr=
m/amdgpu: Add userptr support for KFD&quot;) &gt; Signed-off-by: Amir Sheta=
ia
<amir.shetaia@amd.com>Good catch, a few comments below. &gt; &gt; --- &gt; =
.../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c | 34 +++++++++++++++++++ &gt; =
drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c | 4 ++- &gt; 2 files changed, 37 ins=
ertions(+), 1 deletion(-) &gt; &gt; diff --git a/drivers/gpu/drm/amd/amdgpu=
/amdgpu_amdkfd_gpuvm.c
 b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c &gt; index a5d1d83ee5d3=
..6519251cbcd1 100644 &gt; --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_g=
puvm.c &gt; +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c &gt; @@ =
-1364,6 +1364,25 @@ static int process_validate_vms(struct
 amdkfd_process_info *process_info, &gt; return 0; &gt; } &gt; &gt; +/* Map=
pings removed with AMDGPU_VM_DELAY_UPDATE keep valid PTEs until cleared. &g=
t; + * CS clears them, KFD queues have no CS, so do it before they restart.=
 &gt; + */ &gt; +static int process_clear_freed(struct
 amdkfd_process_info *process_info) &gt; +{ &gt; + struct amdgpu_vm *peer_v=
m; &gt; + int ret; &gt; + &gt; + list_for_each_entry(peer_vm, &amp;process_=
info-&gt;vm_list_head, &gt; + vm_list_node) { That most likely doesn't need=
 to be a separate loop. &gt; + ret =3D amdgpu_vm_clear_freed(amdgpu_ttm_ade=
v(peer_vm-&gt;root.bo-&gt;tbo.bdev),
 &gt; + peer_vm, &amp;peer_vm-&gt;last_update); &gt; + if (ret) &gt; + retu=
rn ret; &gt; + } &gt; + &gt; + return 0; &gt; +} &gt; + ... &gt; diff --git=
 a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdg=
pu_vm.c &gt; index 47cde5459469..dc8476408e9a 100644 &gt; --- a/drivers/gpu=
/drm/amd/amdgpu/amdgpu_vm.c
 &gt; +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c &gt; @@ -1606,11 +1606,1=
3 @@ int amdgpu_vm_clear_freed(struct amdgpu_device *adev, &gt; r =3D amdgp=
u_vm_update_range(adev, vm, false, false, true, false, &gt; &amp;sync, mapp=
ing-&gt;start, mapping-&gt;last, &gt; 0, 0, 0, NULL, NULL,
 &amp;f); &gt; - amdgpu_vm_free_mapping(adev, vm, mapping, f); &gt; if (r) =
{ &gt; + /* PTEs may still be valid, keep the mapping for a retry */ &gt; +=
 list_add(&amp;mapping-&gt;list, &amp;vm-&gt;freed); &gt; dma_fence_put(f);=
 &gt; goto error_free; &gt; } &gt; + amdgpu_vm_free_mapping(adev, vm, mappi=
ng,
 f); I've rejected that change multiple times now, we seriously need a comm=
ent here and/or change the code to make that more clear. amdgpu_vm_update_r=
ange() on a freed range can only fail with -ENODEV. The only other possibil=
ity is that we failed to allocate
 IBs and that is such a hard failure that the VM is unusable after that. In=
 either way it doesn't make sense to keep the freed mapping around. Regards=
, Christian. &gt; } &gt; &gt; if (fence &amp;&amp; f) {
</body>
</html>

--_000_SAWPR12MB999316545A173913A2FE44E530875F2SAWPR12MB999316_--
