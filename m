Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F66606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 17:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vMONYBej
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4658D10E7BF;
	Sun, 13 Dec 2026 17:40:18 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010068.outbound.protection.outlook.com
 [40.93.198.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 186C210E7BF
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 17:40:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hnDcRVSLWJ5yp/AahSAk0uxnOrEs0UUBYO63HnO3R3qI9QjtA6MsBxUirjGXm3QyAKiFWPd1k0mbFwWCw+Gh5Alosc0Ah8XpNcyDHt2dbIr3botKk1iXw2ttXVKRvJrLM4EMSbxkqoEYHV9IPaOMfPoxeVhWL7EKJfvkxZapZpg8Jc2fUslqxuyfRyGn5i5wCO4U3fo6PKPteMDv5sW8qx/FOPd918kqsvXZnNIiACkdCvWaRPfqwAr21uOKCLRiIbNmhf+bb4saJKOqvQo0tUeceHlZyYckno7+/pKi7ymGHX99YS2Cv2SB/WfQupVWE1JrEEfVo+inqOfgQ72Tpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W+ykRfA84J3UtpPKOa6PWyS43LqBfEhxzGrMvBQHuE8=;
 b=p4S9m8UwzYXsWm5UwbqphQVUdYm9dMCmLnHg2M5QKF37x64vRYncNB25HSRp3yKLPyS8t1aKxnwou2b03AFMnxg1B+fSH7GBtOdQ5xJlwJpOAC5wqaE3th00bcZnIKy7MgBezPjS8Y6b+mCXCo2NVCvzhDUf8+1I1A3IRwOr/jRWBwRptB36OHYs90dcjIXRhONRyT/rm7fdSurTJf8uzg6UAQ7hqKwAXkbJXkJs+yN8CV5yOdXCQKZ7QCm0aNM29W0apgZvWI7PAjhfoWSDdAYGOTmNi3MYVjOs37exIg2IWmKzgil3IWPnm9uEQ2NV4FiIMR4ayyyKBxGYS+gT6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W+ykRfA84J3UtpPKOa6PWyS43LqBfEhxzGrMvBQHuE8=;
 b=vMONYBejUmkcjJY+GMU4fk68a3IcM7Tl+uRmvR3LLF7xfwiwyP8TUbodSrGiLv/N6VdDkgggFJS1lFFycPB+VrZ/mexH2QntfsFLYy5pVhb9AbTus/MdhPJ/Q5V0pCG3WqjkxOpnjeRrma2xm5pghybsXLz57VS8iaoMRWmeLcI=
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
Subject: [PATCH v4 5/5] drm/amdkfd: require exactly one memory type in
 ALLOC_MEMORY_OF_GPU
Thread-Topic: [PATCH v4 5/5] drm/amdkfd: require exactly one memory type in
 ALLOC_MEMORY_OF_GPU
Thread-Index: AQHdiyj/DHliuod0mEq05tgBahNtFQ==
Date: Sun, 13 Dec 2026 17:40:08 +0000
Message-ID: <75934b7bdaedec2075aa70ce7fda7c96878c847b.1797143530.git.praneeth.vallem@amd.com>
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
x-ms-office365-filtering-correlation-id: c9e315b3-6440-451b-8a09-08df594021be
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|5023799004|11063799006|261022105027099003|261021121427099003|261026121527099003|261026140227099003|38070700021|18002099003|22082099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info: k0qAJj3SvkQon8XXNx3Q/82pIdvqiXTQ4XmHqMsZ36l5/tlBTTUfbYNk+jZ6yxfE7JkS/RdEy+3i5elo5/e9l4llpIgknKpf8QdJD0C4OZE2/U54Pu0H2XwdJ/Fib1DkceliCooi3GHdgrzT/4C2hUblMmTc5D+SYhZKvS0VGxQbbnWwsJ6x4uzsNutW8z/Z+MDfwMo4zyNq1dqqoNHqVYai49JxWhjwDuEzt5P/zOz9VTnO3MHd56N5KcBRq35oDryayjxaulBoquGA9O5nLWPdai5Ai55t/Hgc0atvyk6/OxNNo2eiTc7wKoxLLjCImbmoXRC6qgO5502jmOTc3vHwwY9KbYoLQgWYXvXf+BBHlcBoMIWFB1xavTaG1V0KA5ygwOVrTILBRNOx4Z9szYpucE0+KFwOIbC588PEb7yNHSCA4HdAtAzoOaA1Zl9NRVIn17PIlkap2ZLApx3LRWL8MbJODpsuGntPxTeVwRgurdjP4VxQgaauerL6JbNk++1gP5GCEehhqxPnI6ITjC4m+gTpjFd7NPeRYQ0uUayxGzKaVuT4tvKRyah2TqmxHCu693tr/xESJRoHTi+blwSx1NPKCkijpNhx3Kh3/MkQK4Z2oK8mBxFCk6KDme+rNyi85W3XtnNeyjBXGPlCTOex4FIw9rd5NqqHvxwmDYazAyhwmtzRTD+vNO80uUDlN9Q90AOagrqe/31JjOyA39bQF4jxxaIlX95hYnIZ4hg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(5023799004)(11063799006)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(38070700021)(18002099003)(22082099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?tsPDYGouwsnPY9OcOtsGFiaSQEAaSh2YISJIpqWiTpgD45hHK+AfTzNjag?=
 =?iso-8859-1?Q?uZ6ds1143aKPtUoyBJ7JReyueMHiWA/I6z6VwdaEL/+ir2PlZ8bKQqZ/iB?=
 =?iso-8859-1?Q?/QJYqkA2OnXFLgd0gabsLBh5ExYRuRhUOf2s88OJ3isecfcYQcfZquhasE?=
 =?iso-8859-1?Q?ZAMXDdWwqmP9iN0TMR4PxlabwPdT+TeAlXpFiiZjKsjeHKqHVx+We8tJ7n?=
 =?iso-8859-1?Q?1AY2vJRGDis3SBiQX084qsblfNVYcnuPnWSvH+y99i8m9l1mdBvtJKxFz3?=
 =?iso-8859-1?Q?lguMIgULJwstmkfybbQ78DCX+Ukxd+E5tSRGdJVt9TwqBweUIUCRRfZaW4?=
 =?iso-8859-1?Q?b8iRqneiVbaa8qSFk/RGCeX4SSNeTz5HpCSoXtR4lk8OJievpbAp3B1HCj?=
 =?iso-8859-1?Q?Msjeh+wNlg0lSXyEKC4cZmfG8NdYJgHcP+5bSR5U95dQJAr3bi71C6N1TQ?=
 =?iso-8859-1?Q?vDdYIy7efHEd7358kdmSoNBj5+Uo+CrxgemGS+w1MKSY9hbaFC3kpfHLLy?=
 =?iso-8859-1?Q?KLwYml/A6o2AZhPWlPoHLsSyyujoxmBQ8QfVK1ASzCcH2fXHC8EUcdvhty?=
 =?iso-8859-1?Q?DujMZv5XFqbCbVcQbEfWvygTCjPG/2bXB+9XOT7uwcOaazo3W53zzLNs9i?=
 =?iso-8859-1?Q?Ev2Wkt90FzXpBg+nOVXUJ6HmgH9RRO0cXrUJw0Cxs5QGzY9PVReePrlyZf?=
 =?iso-8859-1?Q?HzxWNg0ijiPzYB4JWQAojDhjf8OR45kO1xKvOQVC0lgVaZBPd0koxUHwQM?=
 =?iso-8859-1?Q?IL8q+jvty0Iux5/EHM3nWeg7XEowfTaXx4+Ff3JMHz49pLHlsS4lalGwvU?=
 =?iso-8859-1?Q?NLePeCINbRTs96Erc+he159GHeaj9cd0PO9VZcnOvbz0Xwe1v7eAbXbX3e?=
 =?iso-8859-1?Q?8y2bGtQeV61SqqINFOZxgpD9h7+mHxsZ83mVheySVJbg6/zbenBA43DB2Q?=
 =?iso-8859-1?Q?Lvg1QhRfh0oY4HMBUxShwczPNJOE9rAHzoXSEWG9XHXOrS1xP7iZqZZK8I?=
 =?iso-8859-1?Q?/ZAjLd4uYZfwmYuegHyJWoasw7XsSb1lgR6leJdBc5d27SFBmzQBUGbqtT?=
 =?iso-8859-1?Q?HqRXNPzmCnkGF9QhJGoK9lwGSOYKgSra58UQ+uDL/R1c0fTsHUWt87Qi8+?=
 =?iso-8859-1?Q?7bjDGpPYW+Nd5uuhHAIHjJ9hdXzaOXSMJKdLmDjwts9q8RSKIRo3CPsMdM?=
 =?iso-8859-1?Q?L8HKI/zqXtYAHgcCsAUzgixa05tK91KJsS8GPkvEM7dGUgJkt18R3DVjJA?=
 =?iso-8859-1?Q?TIJpxLEBeo1+WoZMOS9eWChT1SV1Zo/T28QaR1XlyuDva7sf3ulWl56oWF?=
 =?iso-8859-1?Q?CSuUnkwwyTkFOqwViRmwohuSh4rLHwOOaLO/D11k6xVF76H8/r/BB5+3rD?=
 =?iso-8859-1?Q?A2vI/T3Lgzj65umE/4Q6LcoMAdUJyx/YkTfaL6nU3y7LTSa1npOJcWWpiX?=
 =?iso-8859-1?Q?/F82O5PoBeMg0SSAvsiBYpIJnXJpvkovvDxZduP8nFFvnu4yE82nkGGM2g?=
 =?iso-8859-1?Q?QwCSuhCDGxqxnvaWtEpuKbAl115r+Q0aHgzhK7yeMb6R9cookEGypO8911?=
 =?iso-8859-1?Q?+O9tQ/nWyINj0Hq7Utl8oKGecqfKP9dIokvE179CxVSxRQg7BrN1dWzVhx?=
 =?iso-8859-1?Q?AJ2qVFP/AZ9warJzuHx5YNI1pVVcPCd7oBZmxzfXQM+7v4wBLC02g7aJjF?=
 =?iso-8859-1?Q?cvCu1LFR1pGQmUEnQ8RUbELwprHkQUTiYd3Qnz7Hzty6NWsb60PHOpwnLt?=
 =?iso-8859-1?Q?9WBZYt2fkRYz/Vdb0sGxU/LR9TC26X7UbTPoGqkGSP5v4K?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c9e315b3-6440-451b-8a09-08df594021be
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 17:40:08.6390 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Hdz8JC4IN+05sUqtncUuIsB6HJwWEDbxXguypveh5pdwFjPxR4aBi7FtaHzAy908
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

AMDKFD_IOC_ALLOC_MEMORY_OF_GPU takes the memory type as one of the VRAM,=0A=
GTT, USERPTR, DOORBELL and MMIO_REMAP flags, but nothing checks that=0A=
only one is set, and the code that handles the BO tests them in=0A=
different orders:=0A=
=0A=
- amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu() picks the domain from VRAM,=0A=
  then GTT, then USERPTR, DOORBELL or MMIO_REMAP, and pins the BO at=0A=
  alloc if DOORBELL or MMIO_REMAP is set and USERPTR is not;=0A=
- amdgpu_amdkfd_reserve_mem_limit() checks GTT before VRAM;=0A=
- free unpins every BO with DOORBELL or MMIO_REMAP set;=0A=
- kfd_ioctl_alloc_memory_of_gpu() takes the doorbell path for DOORBELL,=0A=
  returns the MMIO mmap offset if MMIO_REMAP is set too, and replaces=0A=
  the user address with the doorbell or MMIO bus address for either.=0A=
=0A=
So a combination makes them disagree, for example:=0A=
=0A=
- VRAM | GTT allocates a VRAM BO that is charged to the GTT limit=0A=
  (unless the GPU prefers GTT for VRAM allocations);=0A=
- USERPTR | DOORBELL or USERPTR | MMIO_REMAP, with user memory mapped at=0A=
  the doorbell or MMIO bus address, creates an unpinned userptr BO that=0A=
  free then unpins, which warns in ttm_bo_unpin();=0A=
- DOORBELL | MMIO_REMAP returns a doorbell BO with the MMIO mmap offset;=0A=
- VRAM or GTT together with DOORBELL or MMIO_REMAP creates a pinned=0A=
  ordinary BO that is still handled as a doorbell or MMIO BO. Mapped on=0A=
  its own GPU, a VRAM | MMIO_REMAP BO (on a GPU that does not prefer=0A=
  GTT) takes the dma-buf path of kfd_mem_attach(), where the import=0A=
  returns the BO itself and kfd_mem_attach_dmabuf() sets=0A=
  AMDGPU_GEM_CREATE_PREEMPTIBLE on it;=0A=
- USERPTR together with VRAM or GTT leaves the USERPTR flag on an=0A=
  ordinary BO.=0A=
=0A=
Any process that can open /dev/kfd and a render node can do this.=0A=
=0A=
libhsakmt and the kernel's own allocations (the IB and CWSR buffers)=0A=
always pass exactly one of these flags, and CRIU restore passes the=0A=
flags of the checkpointed BO, which has exactly one. Return -EINVAL=0A=
unless exactly one is set.=0A=
=0A=
Fixes: 5ec7e02854b3 ("drm/amdkfd: Add ioctls for GPUVM memory management")=
=0A=
Signed-off-by: Praneeth Vallem <praneeth.vallem@amd.com>=0A=
---=0A=
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c | 11 +++++++++++=0A=
 1 file changed, 11 insertions(+)=0A=
=0A=
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu=
/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c=0A=
index 143f30a4c38d..d6941d6f1552 100644=0A=
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c=0A=
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c=0A=
@@ -1753,6 +1753,17 @@ int amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu(=0A=
 	u64 alloc_flags;=0A=
 	int ret;=0A=
 =0A=
+	/* The domain and BO type below, the memory limit, the free path and=0A=
+	 * the ALLOC ioctl each test these flags in their own order, so a BO=0A=
+	 * must have exactly one.=0A=
+	 */=0A=
+	if (hweight32(flags & (KFD_IOC_ALLOC_MEM_FLAGS_VRAM |=0A=
+			       KFD_IOC_ALLOC_MEM_FLAGS_GTT |=0A=
+			       KFD_IOC_ALLOC_MEM_FLAGS_USERPTR |=0A=
+			       KFD_IOC_ALLOC_MEM_FLAGS_DOORBELL |=0A=
+			       KFD_IOC_ALLOC_MEM_FLAGS_MMIO_REMAP)) !=3D 1)=0A=
+		return -EINVAL;=0A=
+=0A=
 	/*=0A=
 	 * Check on which domain to allocate BO=0A=
 	 */=0A=
-- =0A=
2.43.0=0A=
=0A=
