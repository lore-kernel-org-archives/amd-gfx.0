Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2BFA606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 17:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4OFwVEwA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6A5D310F22F;
	Sun, 13 Dec 2026 17:40:23 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011017.outbound.protection.outlook.com
 [40.93.194.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D172D10F21A
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 17:40:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wf8qJhOTzi9WejvNhxk9ToxrLjjCBd+BkjWCAWuoO5tgb6j8mDGoeIQvvALVkpZ2fBGFch+oXZU1rdWVcBMMw1qW80OmNscLeqbVPmoPOxlrlg+raekG1ZqUhaUwj9H9G5VpCVMeLGZPlIfmd4nxE1mznNXLnR1/RJ34wkksf/aiBsjOdG2KYzBgwElSek/FkrUrefuFfI4+ZsSdA9ZvcMszlz0sIUmm3fsDRXHLaGuV+oG1C6o+6xUg+2HCuIKjkKD40GrmtW3y/EmS7b0N2VOvK0MbuiC/j7nsOSDtr/XMm00yxH2jpnQUmYYcZxM44OrjCefaNwRhRWS02Wbtng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xDhuVf4x7HoDfW2GC/XxhKTvoX3ZKYyKmGBJBxc+F6U=;
 b=xFG6OqJ+ihisTsAUxYqX+P+xyDtoLBXg+crZTL8kflM392MsinBm/QXEDf6qVcX5v2OA76HWPZNQjkCHbrTCsONJ65FzpeZ/eiNWCo4xQI0OXYLmulERz4+f1hCQP1Vpvx097TrHg9K3zblqjn0xqvMlOm3nRIsUP1Y6tD9AQBSS5uejpAbB/mwSSNPeaxvxbQNOzZRRp8Orsjekn0MZZD+ND0XTUn62iZjgKTa34/BHkNEw4gcbWOpU5D+iEoInhALYOdJCEDDIPuXmVUnZiKtpcR6ZzBOnNvTP+JUgy6bQf7dA1J6eFVTxCRjOXpv1ujC7RkX7rD4Vvndd9QJYlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xDhuVf4x7HoDfW2GC/XxhKTvoX3ZKYyKmGBJBxc+F6U=;
 b=4OFwVEwA2GGDrmV27+I5WXYz0XTaPrKu3wed3AzcLaqeFj8qDSYcWVo5jn94j9UCmCAKYym0edyfkOKe7cTbkQP7MfQmdjB1cb3ERacm66wOlLxhUU8OnmCXG/tcq2x640aCSCDMZiI9QYYmdeWQMsRrmINiCWMRXtQTtUtQwUs=
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by SA3PR12MB7950.namprd12.prod.outlook.com
 (2603:10b6:806:31c::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 17:40:08 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 17:40:08 +0000
From: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Kuehling, Felix" <Felix.Kuehling@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
 "Yang, Philip" <Philip.Yang@amd.com>, "Averineni, Sai Ankith"
 <SaiAnkith.Averineni@amd.com>
Subject: [PATCH v4 2/5] drm/amdkfd: reject devices without a VM in the map and
 unmap ioctls
Thread-Topic: [PATCH v4 2/5] drm/amdkfd: reject devices without a VM in the
 map and unmap ioctls
Thread-Index: AQHdiyj+mQxudoaawkGp7nHCMwkA3g==
Date: Sun, 13 Dec 2026 17:40:07 +0000
Message-ID: <1a4a0f57b9c49eef64c689004520c100151a70bc.1797143530.git.praneeth.vallem@amd.com>
References: <cover.1797143530.git.praneeth.vallem@amd.com>
In-Reply-To: <cover.1797143530.git.praneeth.vallem@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV2PR12MB903269:EE_|SA3PR12MB7950:EE_
x-ms-office365-filtering-correlation-id: 7fc0e64b-119a-400f-c840-08df59402146
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|5023799004|11063799006|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|38070700021|18002099003|22082099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info: DAU8y2Nwi3BV4EptalHmqjO6zjp9wqO6PlJcMKF0w8HNaL+xxYZfsIbCF+4+NaVRB1H7b2aGAb+ys5liwrjqTywZJR7r4eYkqq+RnkJKl3MKNd9d24O3U5oPdGRH6hkpDHXvAiTzgtCOpc2ZE/H/B2DhVCFCbrCcLQz/vt+Xbh+oJgw61Nz3KzbfQU3EanTT7Tijmbv8nwlnxVo3IHhJJ8IIMmJqJjjVx7nOf3Ygzfqw5DZ4M4Qidj5ubpiCRBRxiuQfpRA8Xryp/T8PVhYA38VMQofg66ybdI0SYn5bSUAE1fw9icE8V5cd1YX5/JIazxKEr3EgU+f0KSqZ+NqecevaPeGAeqiQ9Nyj9pxG4XuftEsWZwpXuKp9c52niapE4vXuq/OEpm9JgWZs6TPtcxf7EVx49awlqNPgAvVqL5sjaAo43i8ybCzy+uyUN5z0xFFtATJJn1MoaVr573QAq8NXEm94pwkOCptIB0/LETTxhvpCeM4LpqxSiSODpGDPguBdGhVrL0j7ZDJcR1iSlT3n4i6zXAJlozH43QMKU0tPJ9hdfq5Fy9e4Mn+Yo5qJ8WNvOW3BtF4pbj6GAoucni/scuQHyflf1NBGIm/5FbF/KJuMs0KHoz7atpWpGAwgJ7IJ07qXy1CWHg3e9mniFRGtegesgjEwfp24sODqe46iTJUvGeyf9HFa0mBqXo4dp9Qzdg9+IgUoeNPTpGwMp1wpMuHD7HYm2mbiFeJ+Vtg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(5023799004)(11063799006)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(38070700021)(18002099003)(22082099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?fBXSIk8zBbVXjJRf8lE4DbsEf2H1XFQIK30fiYfRPDzNihSLQf1LavOVeD?=
 =?iso-8859-1?Q?erv9zpaGMJB+vqcJmTV+c6mmGdACWMTpi1GNKLtPbEfi9Sk2JBlNE0gT/p?=
 =?iso-8859-1?Q?7fMlP1pCOMT/sdxMKgBNh3uCOUZk3+r9RP292mZIJSG0le1VcVI0Cp3kCg?=
 =?iso-8859-1?Q?NbBaoGRJi8BPNJvr/j8DRDA/JtQWeJEElbiNlbSY85GawP0MfSnI3OuvO4?=
 =?iso-8859-1?Q?qzSOL8LPp9poTM7AIgTvCykhX/xuRgYFJUXEG87ENyTcTB6h89DkdyLHfd?=
 =?iso-8859-1?Q?FYHiF6fJVOSrMqndVlCkWacPpPdm9SudoYkEaAhQ5RLV/M4uq2xgq3vj/8?=
 =?iso-8859-1?Q?T3xUs2MR4pZ9keX0oDT02hmMeJzpmk+9C+g6rfUC6elxNVC8Kw5hdPOitN?=
 =?iso-8859-1?Q?PxhkqPW3nApa+6kiGLAAJx1NCgcPoFUKcAJHngRM3eb3udaocBh2W85IVw?=
 =?iso-8859-1?Q?6a0UijNHKXNd7Z0hF7EDiPFlvPOCrHFKzXhn7Q7gdEDLZ+gpQ7iwroO38z?=
 =?iso-8859-1?Q?63vpNRqgRLHjB6UPxu5HElLaOL0vUaEueBKlVZN/Cq1rLPefpJg3bmpoAV?=
 =?iso-8859-1?Q?jm6SJxNOuYchBLX5/7fTC2Wnv4yieC/06ajEwCcqHoSLSp7HFhFMZEQgn8?=
 =?iso-8859-1?Q?MD+WylzicPH/hreX1/LAACEMUPAEZ3unElLM0uPplGRRR/zM9K4p64V0lt?=
 =?iso-8859-1?Q?0Fd388l7qc0x4YcnC89IAY+mxzp9FbNOsKGZ0ubAdDv5RgjCCtF2BD9PmQ?=
 =?iso-8859-1?Q?+qUQyi4vcY+/UkJ6Q6t+CnzaOSJnRqsWsYh8mgTCBLyYe8PfKCpZqxv7YW?=
 =?iso-8859-1?Q?EgtfCVRCDg+cPKi9hzzg8mMq6F1WAKTnWe84Mhsg1s1YmR2ur3H+mCBmXf?=
 =?iso-8859-1?Q?uK5JMgKpT/jU1I7hHvFgRgNNnjw/6VONXdYJOjQlgjGUrQ8Kmd3wvB/VDM?=
 =?iso-8859-1?Q?jbwOA5WO3DEPAw91gFj6A6tNj8W0M12mDfiWU4c27M0YAIlcjYALCXl4nY?=
 =?iso-8859-1?Q?7sHCzZQBjeLlhLeR9V3yqWFKeGlIXB8QkzPUrsQIrjeZ7zIFEQQ7pT0QDD?=
 =?iso-8859-1?Q?N/Po1exvkRYVxHeLoNFI2FwMzdOg5SLbDt7shRkl7x1E1qlx2rOLN+aNAK?=
 =?iso-8859-1?Q?u+lRDSknLSdIHOi0+5qWZRsEmGoqtDSxvprX/XC7t/KS9Y+CtHpaoZmN9U?=
 =?iso-8859-1?Q?aXtJ6iQWju1QH3oMcRA+XksSYHSkaVdUspnihoelYZhdpBi10kmqb+oFix?=
 =?iso-8859-1?Q?zm4Sdh0eNj2ylbPbdljShZru8eMmhk3B+MoVi2/uF/xlGE6NdY5poRFBES?=
 =?iso-8859-1?Q?QkhjF+gD6pyianM/32/rOkd77QCgDZz2mtyeyJTokCWvZf8V5JJg4A6gq/?=
 =?iso-8859-1?Q?toWrIjlkAgkkFPyd/gETNrBPjpmOKdAb+4P4IQYZmyy4zxRla/bfCNfhB8?=
 =?iso-8859-1?Q?VfUrO+QT5clsr/NYPwZhX1R/bvzKMQ1UbiYTtsysCr4kKC0tZ3rqG2DS4t?=
 =?iso-8859-1?Q?GkIyD7B2uUGUrIHMqocCOJ3RKzT1GTmXs25aqtPcxgIHPXEem1uB+roCOF?=
 =?iso-8859-1?Q?jkkS9vxcKdosPvmCpQJZOR/RzmALXb1wQmAgcRVkO4JWQdf8cmDzvrF/FU?=
 =?iso-8859-1?Q?U9PvoJPPuhq2dqSaYW4mOhqMeE2+NmIaqT32PF7SxbJz1S9Ks8d+Cp1VFe?=
 =?iso-8859-1?Q?/weFU28XP9oE1Db5onY6t8+LWjzeyGuzSDyPsM8Pi6ChFm4qHUaudFNX1d?=
 =?iso-8859-1?Q?pVrNcQRWjixNwau4q8E7WnAa/+eKpgvKz/iiaSzpwIQEF8?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7fc0e64b-119a-400f-c840-08df59402146
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 17:40:07.7538 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: nxNlE0VdIOyK6qFA6BL7bvWwe7VHYkiCbumVFKmKf5iyoDxUhsKRCyR2dh2XKpzk
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7950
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

A process has a process-device for every GPU it can see, but that=0A=
device's drm_priv stays NULL until the process calls=0A=
AMDKFD_IOC_ACQUIRE_VM on it. kfd_ioctl_map_memory_to_gpu() and=0A=
kfd_ioctl_unmap_memory_from_gpu() only check that each device ID=0A=
resolves, and then use drm_priv:=0A=
=0A=
- the unmap loop passes it to amdgpu_amdkfd_gpuvm_unmap_memory_from_gpu()=
=0A=
  without binding the device, so nothing checks for a VM;=0A=
- the map loop binds the device, and kfd_bind_process_to_device()=0A=
  returns -ENODEV without a VM, but only for the entries at or after=0A=
  n_success;=0A=
- the flush loop after each of them runs over every entry, including=0A=
  those below n_success: MAP calls kfd_flush_tlb() and UNMAP calls=0A=
  kfd_flush_tlb() and amdgpu_amdkfd_gpuvm_dmaunmap_mem(), which=0A=
  dereference drm_priv_to_vm(drm_priv).=0A=
=0A=
Any process that can open /dev/kfd and a render node can oops the=0A=
kernel this way. A reproducer that allocates a buffer on one GPU and=0A=
passes the ID of a second GPU, on which it never acquired a VM, gives=0A=
for UNMAP with n_success =3D 0:=0A=
=0A=
  BUG: kernel NULL pointer dereference, address: 0000000000000088=0A=
  RIP: 0010:amdgpu_amdkfd_gpuvm_unmap_memory_from_gpu+0x1a/0x170 [amdgpu]=
=0A=
=0A=
and for MAP with n_devices =3D n_success =3D 1:=0A=
=0A=
  BUG: kernel NULL pointer dereference, address: 0000000000000088=0A=
  RIP: 0010:kfd_ioctl_map_memory_to_gpu+0x286/0x370 [amdgpu]=0A=
=0A=
Fail both calls with -ENODEV when a device in the array has no VM, in=0A=
the first pass that already looks up every ID, so that no device is=0A=
mapped or unmapped and n_success is left as passed in. MAP already=0A=
returned -ENODEV for such a device at or after n_success, but only after=0A=
mapping the devices before it, so both ioctls now report it the same way=0A=
wherever it is in the array.=0A=
=0A=
Fixes: 5ec7e02854b3 ("drm/amdkfd: Add ioctls for GPUVM memory management")=
=0A=
Fixes: bffa91dadf59 ("drm/amdkfd: start using tlb_seq from the VM subsystem=
")=0A=
Co-developed-by: Sai Ankith Averineni <SaiAnkith.Averineni@amd.com>=0A=
Signed-off-by: Sai Ankith Averineni <SaiAnkith.Averineni@amd.com>=0A=
Signed-off-by: Praneeth Vallem <praneeth.vallem@amd.com>=0A=
---=0A=
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c | 12 +++++++++---=0A=
 1 file changed, 9 insertions(+), 3 deletions(-)=0A=
=0A=
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/amd=
/amdkfd/kfd_chardev.c=0A=
index 34126b50eca4..2adbc827268b 100644=0A=
--- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c=0A=
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c=0A=
@@ -1333,9 +1333,10 @@ static int kfd_ioctl_free_memory_of_gpu(struct file =
*filep,=0A=
 }=0A=
 =0A=
 /*=0A=
- * Check every device ID in the array before the map/unmap loop changes an=
y=0A=
- * device: a call that fails part-way would skip the sync and TLB flush fo=
r=0A=
- * the devices already done, and the flush loop walks the whole array.=0A=
+ * Check every device in the array, and that it has a VM, before the=0A=
+ * map/unmap loop changes any device: a call that fails part-way would ski=
p=0A=
+ * the sync and TLB flush for the devices already done, and the flush loop=
s=0A=
+ * walk the whole array and use the VM of every device.=0A=
  */=0A=
 static int kfd_check_devices(struct kfd_process *p, const u32 *devices_arr=
,=0A=
 			     u32 n_devices)=0A=
@@ -1350,6 +1351,11 @@ static int kfd_check_devices(struct kfd_process *p, =
const u32 *devices_arr,=0A=
 				 devices_arr[i]);=0A=
 			return -EINVAL;=0A=
 		}=0A=
+		if (!pdd->drm_priv) {=0A=
+			pr_debug("GPU 0x%x has no VM acquired\n",=0A=
+				 devices_arr[i]);=0A=
+			return -ENODEV;=0A=
+		}=0A=
 	}=0A=
 =0A=
 	return 0;=0A=
-- =0A=
2.43.0=0A=
=0A=
