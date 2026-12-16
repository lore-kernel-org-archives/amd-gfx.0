Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE66D606A333
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 11:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZZhVtpMy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 07E321127C4;
	Wed, 16 Dec 2026 11:41:44 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013011.outbound.protection.outlook.com
 [40.93.196.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 77BDA1127BF;
 Wed, 16 Dec 2026 11:41:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wU1dhsMF25bAgELI8bVJLrgD2U7dFQYxDpKsxEaKvAWttxmkdao2W2c6alOcuMjeKWvZB0Xzu5SKCbQxNGglHAx3NF3V7+ETLUlZZBbRSF8+J+6N4ALSjyY05kjnlJxuKvQEKKuAvGPC0Qr/1hOvvU/RY7HtPJOshtVn7vnf3PLF7GL90tvclJLVOVgu43RD5pQwG2Qrfc7gLTNmGcjZa9VVKWLH97CVd7VYNwykobY1+KWm8/DxUCs5UrOzGqt0/kjNOOkVH6qRrwXBKDi4idw8ttNbGaVzeGQIDafjsAg7A2dVposdm9qv+VL/favYSwNLV2cQ1K/wO6dnyl/3KQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FewZhNkCPNAHkznJRKKg+i2sGQTwcCBrXQnvcGW2hvU=;
 b=Nci+6AhyRhrOcPzYCehpkxJ32Zayah3JGLW81r6VKRvPKzOHDk5pBXXAaty5YdPQut4bFXaKdjAEXPzxTg5+jlF/DWYcs9/yffcTVkT5gE7+v6OnDQgvKMmc2BO0v8DbVnh2Zg2KUs51TUbSAS8EE8Nmi0oJ+vCGhZ59N7/Cy+IYiKni+vfYZnGzX6dY7Xw7QEk1/1pMgYqnoTo9qVIYzi6qLcIvmCzFI9lfuPUEIvQTK2CJIq7Gqi+ZkWG/9ornVV4lbHPmf6TJcfcv7bTrZGyEdiNDbt3a/n1BkvIwUyd8IzIOGaMtU8r3OW897Gn7Q6ivTrZ52mho7Rax7gXyJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FewZhNkCPNAHkznJRKKg+i2sGQTwcCBrXQnvcGW2hvU=;
 b=ZZhVtpMyi3eIKAGBhZoCfXsZS+wnofhXkcklsyolqezs9BIRylqAIFg9Oykv0qwrLnIz8Pul3YOSIEnO1goykyXsref8nLKM9wlftQlZXtvlX7rdbZTxgkDJR42hd2WWzqziUJGnROa0zTWxIvuEoHOXmaNle0bLNRbelUzCfUo=
Received: from BL1PR12MB5302.namprd12.prod.outlook.com (2603:10b6:208:31d::13)
 by PH0PR12MB7079.namprd12.prod.outlook.com (2603:10b6:510:21d::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 11:41:33 +0000
Received: from BL1PR12MB5302.namprd12.prod.outlook.com
 ([fe80::8c78:e3cc:4ac2:d029]) by BL1PR12MB5302.namprd12.prod.outlook.com
 ([fe80::8c78:e3cc:4ac2:d029%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 11:41:33 +0000
From: "Deng, Emily" <Emily.Deng@amd.com>
To: Ziheng Wei <zihengw03@163.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH v3 2/2] drm/amdgpu: cancel SR-IOV bad-page works in
 fini_hw before teardown
Thread-Topic: [PATCH v3 2/2] drm/amdgpu: cancel SR-IOV bad-page works in
 fini_hw before teardown
Thread-Index: AQHdjTUpG8zHVIFecUOP2ph1krDyGLdfilwg
Date: Wed, 16 Dec 2026 11:41:33 +0000
Message-ID: <BL1PR12MB53027E3956574DEDC07D4A888F5E2@BL1PR12MB5302.namprd12.prod.outlook.com>
References: <20261216081159.412983-1-zihengw03@163.com>
 <20261216081159.412983-2-zihengw03@163.com>
In-Reply-To: <20261216081159.412983-2-zihengw03@163.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-16T11:41:28.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR12MB5302:EE_|PH0PR12MB7079:EE_
x-ms-office365-filtering-correlation-id: b346f8dd-d7ca-4650-ebaf-08df5b6988e2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|38070700021|10067099003|261021121427099003|261021123027099003|261022105027099003|261028144727099003|261022075727099003|261026140227099003|261026121527099003|261102123227099003|261009220027099003|261009221227099003|261009223327099003|261009223027099003|261009221727099003|6133799003|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info: xDIQdCu2sVzNkNMoJ6nqBFxHh2YQbVJzpY5yiATshoQIdZ8YEE3v18hLo0AVch5y5/kG5ZnfZOvKwJmVvIah8/EzWSv+tP/82dWDit9OfW0wKsIcYcc1azlB7KeR6ASVX2o2NqnCqzyjUhhU/aYpE2jDFYdsDfLVpL/edx3hVTVDz24sqrrXHHHQ4kyjFvBJt3uFKubpfbmVq5k0GIdJ7ASoES8kq4LjCj7l+qarm4nnyK4klY4Pao+VwXg27lQuwYaX9hNyFLZamszivwY7fvZvcLuHarV16mTbeHkiCMkM2zKsPNBEFcKaa0ZkY0P/XrSbeCYNVntZDOpLyyQu4NJOfySvQuhsmnXFAf4AMi8IkDSG8odPARvH8rNwlu1ZGT7Y0ECy/VX45BRz0a/X8HTgTeDej5M9MTqMbgjbst6SDspX1L/QBhOJ6ymPHEgubd+cr1XmQZSFrf54EtJlt+FXa+WJSz9aURoiU+43MQUlKeFb5DS2QWDtpe6k8O1xTRQvyldtpt5GfHUdqIHe1KwpQk2CczzXmVspBUXMjw8WoYMk4qVvc3Jd2nY6Hj9gDcwZKMIbe5LsOjkpidi/LghvJU4XEhj3bvMinzyt9pOTJnlc/OOZg7kJVkPCr5Bgv7D7Bd3qbKaoHc8T8jNKsZhc6LWp5AlDZbZwOUqNZ5Y=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BL1PR12MB5302.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261021121427099003)(261021123027099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261009220027099003)(261009221227099003)(261009223327099003)(261009223027099003)(261009221727099003)(6133799003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?O+CyFi5Z24GnvlcAmpepNL3kjLX95VbrgL8BWP/KUUH0uIm3d8nYj+0sbWoZ?=
 =?us-ascii?Q?17IB26WGkjR7TdZ4gyZlv0jQgyDcPdh/aLabE9W3OlzOz3dablbQbN1y1cNg?=
 =?us-ascii?Q?tb/mbrPhQ07L7t8dQdyrsAnC7lYo+mJFbGCveJwx/0i0yabmdLsokpqqWCnZ?=
 =?us-ascii?Q?inQt9MXlXMadCszrzQjml8hI+/+E88YaGqe4nYPIuN567vj7zFOPu3PQj4hB?=
 =?us-ascii?Q?I6KVUuvXPj0dPcfXF4lFE4FjkwvGBeqiPL0hG/rz9p4hBVqIQF6cTHOD0j6b?=
 =?us-ascii?Q?wva7tv3gvUMttRH6txp4VZbmSETu25C0hOkDKHBoVSYdJCq7AO4rf2oriWwS?=
 =?us-ascii?Q?erEconJlU3rosUj09b4Ze3Jpiic1g+Hfye6xsBFaZF8E5LLbFV8K6v+0c755?=
 =?us-ascii?Q?4rrfSKFZ+kqCxgshkBVUeJ1DSu0MGxMGG0pWkTmJsIU4ztkpD46haN1xejLq?=
 =?us-ascii?Q?5Lxy9WSFD1UPFh7ueMBzzSIRibEOntIvvu2SbqTl8jkggkwEAYEbf+JQg3im?=
 =?us-ascii?Q?zkHkLEWsw9Hg663HxYJLLmOoA6QDzZjof/NBt9pQQPnWbG3EioJWTs/p1ILr?=
 =?us-ascii?Q?0uNsKfjYvUGTVASmeAFIHoHiZQxxxVkisrdeZ53oPK15MUdjNkvaEnG4gMvh?=
 =?us-ascii?Q?u2nSoNvj5MuPECm2VjEo20VpO6QCYydM2Zr6j9tDm00odeR3SrWAhJYRWMhc?=
 =?us-ascii?Q?p/h/mCRnMsKCU1XVelUnZR/bU60kgf26/AdPH41c2NRMtIbck70a0fISZULP?=
 =?us-ascii?Q?nRLbRFnvxxBjF5g2lXdEFzB1S/nXlagW++PdfbF/qY515ldC2J6uze/r867G?=
 =?us-ascii?Q?0H4bOUFqiXF67HFE1DehKSW26tfdYnrkn3cmTTfSH55aZ1h0EzULggKrG9Es?=
 =?us-ascii?Q?3Dvr1jGFnxp42n8aOHZuyi+vj5akDX6wvcp1YDiSJxtEOTO4b6xmn0/55LoD?=
 =?us-ascii?Q?QkmsYZt5GCUfgQZeSTmbIQCgZClOhqusjAM3SuvzK/3kn/ikli10AADow94k?=
 =?us-ascii?Q?g8sf9jDKsJb2Ee9KFn/Wgvs9k9IGGNo90QXTGnjSdu+0Y9NPXHjUnS9AzbrR?=
 =?us-ascii?Q?hDsntmS7ow4npJNTv826oM4YfIL+pcY/5GYvid/cAr+3G+zC8ioDLnAh+AqJ?=
 =?us-ascii?Q?hLkhdAlf9AjomFwd8dje2EiR0oRPO5EVZJhifZvMrH0UgQtdQXJ61iyFoGll?=
 =?us-ascii?Q?ysV5gxwthhnwsJeBbSbhI/OjVXJoEy6FnmH3LU7ahvxdM+HsDfctcfngAqAz?=
 =?us-ascii?Q?8Wv93qKyqdwrj3SZsualhhZOMSfWs3tIZvekWFVF6+CK0xunH2ZOnKbz3Vt5?=
 =?us-ascii?Q?wSFrZ9FMZhuUaV02wG71J7rVe6N2KID0AluVFGGxxaXU1+t6Vd90r3jCDXAV?=
 =?us-ascii?Q?atxG37N0P6AVqOQKC/Nhzu9ajm3U6IaV/fGJhov8BUsVir3NTCRItxdRo2j6?=
 =?us-ascii?Q?HRQrrTBryYLCoutzn60VXITgrLxwXGExIyB18yZzAaKlRCGcqwuJqePOnDDW?=
 =?us-ascii?Q?q/NNDDPGaTFqC64lwMiq7joqFSADV0heDQGRUuWN1LbqljelT22OadAQf4jc?=
 =?us-ascii?Q?RNZab6rElEy26BxXQLiK2ozkXGMT89fKuDIYyWckOQDF1Br0VzDKbsbk3ojx?=
 =?us-ascii?Q?+MDY0C6oes41W52kT7fiqgHPoVt7cOiVxBJfwyhmgrgUFBzWhASw0Iikjp8E?=
 =?us-ascii?Q?rUO6S1PmJM1K1mdEW4WlZI+3pVObGtp6/xg6n9vBEbUYqBHh?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5302.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b346f8dd-d7ca-4650-ebaf-08df5b6988e2
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 11:41:33.5828 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /62Cu4z5EDsQ/2LcOYDC7SmYNgslX9stE2ofSK69hDKrhjQqGunGUNByDDMxYwxR
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB7079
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

Reviewed-by: Emily Deng <Emily.Deng@amd.com>

Emily Deng
Best Wishes

>-----Original Message-----
>From: Ziheng Wei <zihengw03@163.com>
>Sent: Wednesday, December 16, 2026 4:12 PM
>To: Deucher, Alexander <Alexander.Deucher@amd.com>; Koenig, Christian
><Christian.Koenig@amd.com>; David Airlie <airlied@gmail.com>; Simona Vette=
r
><simona@ffwll.ch>
>Cc: Deng, Emily <Emily.Deng@amd.com>; amd-gfx@lists.freedesktop.org; dri-
>devel@lists.freedesktop.org; linux-kernel@vger.kernel.org; stable@vger.ker=
nel.org
>Subject: [PATCH v3 2/2] drm/amdgpu: cancel SR-IOV bad-page works in fini_h=
w
>before teardown
>
>On SR-IOV VFs, mailbox interrupt handlers schedule
>virt->req_bad_pages_work and virt->handle_bad_pages_work onto the global
>system workqueue. Those workers stop vf2pf_work, access mailbox MMIO, read
>PF2VF exchange tables, update virt->virt_eh_data, reserve retired VRAM via=
 TTM,
>and re-arm virt->vf2pf_work through amdgpu_virt_xchg_start_work(). Neither=
 bad-
>page work item is canceled during amdgpu_device_fini_hw(), so either worke=
r can
>run concurrently with the FINI mailbox handshake or survive into
>amdgpu_ras_pre_fini(), amdgpu_device_ip_fini_early(),
>ttm_device_clear_dma_mappings(), amdgpu_device_unmap_mmio(), or
>amdgpu_virt_release_ras_err_handler_data(),
>causing use-after-free, unmapped MMIO access, or re-arming of vf2pf_work a=
fter
>teardown.
>
>Consolidate both identical work handlers into amdgpu_virt.c and initialize=
 vf2pf_work,
>req_bad_pages_work, and handle_bad_pages_work once in amdgpu_virt_init() w=
hen
>a VF is detected, rather than re-initializing them in mailbox IRQ setup. G=
uard mailbox
>IRQ scheduling with READ_ONCE(adev->shutdown), guard the bad-page workers
>with
>READ_ONCE(adev->shutdown) and pci_dev_is_disconnected(adev->pdev), make
>amdgpu_virt_xchg_stop_work() unconditionally cancel vf2pf_work on VFs, and=
 drain
>both bad-page works along with vf2pf_work before
>amdgpu_virt_request_full_gpu(adev, false) and again after
>amdgpu_irq_fini_hw() in amdgpu_device_fini_hw().
>
>Found by LLM-assisted static analysis.
>Compile-tested only on x86_64; not tested on real hardware.
>
>Fixes: 5da3d8820dd3 ("drm/amdgpu: Implement Runtime Bad Page query for VFs=
")
>Cc: stable@vger.kernel.org
>Signed-off-by: Ziheng Wei <zihengw03@163.com>
>---
>v2 -> v3:
>- Restrict this fix strictly to amdgpu_device_fini_hw() teardown; drop
>  the suspend/resume defer-and-replay pending flags and xchg(bool) so no
>  interleaved-handshake race or cross-arch xchg() build failure is
>  introduced (Emily Deng).
>
>v2: https://lore.kernel.org/r/20261215030755.276310-2-zihengw03@163.com
>v1: https://lore.kernel.org/r/20261214132647.227888-1-zihengw03@163.com
> drivers/gpu/drm/amd/amdgpu/amdgpu_device.c    | 12 +++-
> drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c      | 56 ++++++++++++++++---
> drivers/gpu/drm/amd/amdgpu/amdgpu_virt_xchg.c | 17 ++++--
> drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c         | 37 +-----------
> drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c         | 37 +-----------
> 5 files changed, 75 insertions(+), 84 deletions(-)
>
>diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
>b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
>index 557292ea2..5dcd5e140 100644
>--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
>+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
>@@ -4367,7 +4367,7 @@ void amdgpu_device_fini_hw(struct amdgpu_device
>*adev)
>       if (adev->mman.initialized)
>               drain_workqueue(adev->mman.bdev.wq);
>
>-      adev->shutdown =3D true;
>+      WRITE_ONCE(adev->shutdown, true);
>
>       unregister_pm_notifier(&adev->pm_nb);
>
>@@ -4375,8 +4375,10 @@ void amdgpu_device_fini_hw(struct amdgpu_device
>*adev)
>        * to avoid preemption on IB test
>        */
>       if (amdgpu_sriov_vf(adev)) {
>-              amdgpu_virt_request_full_gpu(adev, false);
>+              cancel_work_sync(&adev->virt.req_bad_pages_work);
>+              cancel_work_sync(&adev->virt.handle_bad_pages_work);
>               amdgpu_virt_xchg_stop_work(adev);
>+              amdgpu_virt_request_full_gpu(adev, false);
>       }
>
>       amdgpu_device_set_pg_state(adev, AMD_PG_STATE_UNGATE); @@ -
>4415,6 +4417,12 @@ void amdgpu_device_fini_hw(struct amdgpu_device *adev)
>
>       amdgpu_irq_fini_hw(adev);
>
>+      if (amdgpu_sriov_vf(adev)) {
>+              cancel_work_sync(&adev->virt.req_bad_pages_work);
>+              cancel_work_sync(&adev->virt.handle_bad_pages_work);
>+              amdgpu_virt_xchg_stop_work(adev);
>+      }
>+
>       if (adev->mman.initialized)
>               ttm_device_clear_dma_mappings(&adev->mman.bdev);
>
>diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
>b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
>index 0af34b036..49dbb01db 100644
>--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
>+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
>@@ -602,24 +602,64 @@ static void amdgpu_virt_init_ras(struct amdgpu_devic=
e
>*adev)
>       adev->virt.ras.cper_rptr =3D 0;
> }
>
>+static void amdgpu_virt_req_bad_pages_work(struct work_struct *work) {
>+      struct amdgpu_virt *virt =3D container_of(work, struct amdgpu_virt,
>+                                              req_bad_pages_work);
>+      struct amdgpu_device *adev =3D container_of(virt, struct amdgpu_dev=
ice,
>+                                                virt);
>+
>+      if (down_read_trylock(&adev->reset_domain->sem)) {
>+              if (!READ_ONCE(adev->shutdown) &&
>+                  !pci_dev_is_disconnected(adev->pdev)) {
>+                      amdgpu_virt_xchg_stop_work(adev);
>+                      amdgpu_virt_request_bad_pages(adev);
>+              }
>+              up_read(&adev->reset_domain->sem);
>+      }
>+}
>+
>+static void amdgpu_virt_handle_bad_pages_work(struct work_struct *work)
>+{
>+      struct amdgpu_virt *virt =3D container_of(work, struct amdgpu_virt,
>+                                              handle_bad_pages_work);
>+      struct amdgpu_device *adev =3D container_of(virt, struct amdgpu_dev=
ice,
>+                                                virt);
>+
>+      if (down_read_trylock(&adev->reset_domain->sem)) {
>+              if (!READ_ONCE(adev->shutdown) &&
>+                  !pci_dev_is_disconnected(adev->pdev)) {
>+                      amdgpu_virt_xchg_stop_work(adev);
>+                      amdgpu_virt_xchg_start_work(adev);
>+              }
>+              up_read(&adev->reset_domain->sem);
>+      }
>+}
>+
> void amdgpu_virt_init(struct amdgpu_device *adev)  {
>       bool is_sriov =3D false;
>       uint32_t reg =3D amdgpu_virt_init_detect_asic(adev);
>
>+      /*
>+       * Initialize SR-IOV exchange and bad-page work items once when a V=
F is
>+       * detected, before early init or IRQ setup, so teardown can safely
>+       * cancel them on any failure or unload path.
>+       */
>+      if (amdgpu_sriov_vf(adev)) {
>+              INIT_DELAYED_WORK(&adev->virt.vf2pf_work,
>+                                amdgpu_virt_update_vf2pf_work_item);
>+              INIT_WORK(&adev->virt.req_bad_pages_work,
>+                        amdgpu_virt_req_bad_pages_work);
>+              INIT_WORK(&adev->virt.handle_bad_pages_work,
>+                        amdgpu_virt_handle_bad_pages_work);
>+      }
>+
>       is_sriov =3D amdgpu_virt_init_req_data(adev, reg);
>
>       if (is_sriov) {
>               amdgpu_virt_xchg_notify_region(adev);
>               amdgpu_virt_init_ras(adev);
>-
>-              /*
>-               * Initialize the vf2pf work here, before early init writes
>-               * vf2pf_update_interval_ms, so a teardown after a failed i=
nit
>-               * can cancel the work safely.
>-               */
>-              INIT_DELAYED_WORK(&adev->virt.vf2pf_work,
>-                                amdgpu_virt_update_vf2pf_work_item);
>       }
> }
>
>diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt_xchg.c
>b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt_xchg.c
>index 26e6b1597..1f353ecd4 100644
>--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt_xchg.c
>+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt_xchg.c
>@@ -273,6 +273,9 @@ void amdgpu_virt_update_vf2pf_work_item(struct work_st=
ruct
>*work)
>       struct amdgpu_device *adev =3D container_of(work, struct amdgpu_dev=
ice,
>virt.vf2pf_work.work);
>       int ret;
>
>+      if (READ_ONCE(adev->shutdown) || pci_dev_is_disconnected(adev->pdev=
))
>+              return;
>+
>       ret =3D amdgpu_virt_read_pf2vf_data(adev);
>       if (ret) {
>               adev->virt.vf2pf_update_retry_cnt++;
>@@ -382,11 +385,14 @@ void amdgpu_virt_read_pf2vf_data_early(struct
>amdgpu_device *adev)
>
> void amdgpu_virt_xchg_stop_work(struct amdgpu_device *adev)  {
>-      if (adev->virt.vf2pf_update_interval_ms !=3D 0) {
>+      if (!amdgpu_sriov_vf(adev))
>+              return;
>+
>+      if (adev->virt.vf2pf_update_interval_ms !=3D 0)
>               dev_info(adev->dev, "clean up the vf2pf work item\n");
>-              cancel_delayed_work_sync(&adev->virt.vf2pf_work);
>-              adev->virt.vf2pf_update_interval_ms =3D 0;
>-      }
>+
>+      cancel_delayed_work_sync(&adev->virt.vf2pf_work);
>+      adev->virt.vf2pf_update_interval_ms =3D 0;
> }
>
> static int amdgpu_virt_xchg_set_data_table_va(struct amdgpu_device *adev)=
 @@ -
>468,6 +474,9 @@ int amdgpu_virt_xchg_start_work(struct amdgpu_device *adev=
)  {
>       int r;
>
>+      if (READ_ONCE(adev->shutdown) || pci_dev_is_disconnected(adev->pdev=
))
>+              return 0;
>+
>       r =3D amdgpu_virt_exchange_data(adev);
>       if (r)
>               return r;
>diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
>b/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
>index fe36e1f52..de41ff79f 100644
>--- a/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
>+++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
>@@ -337,37 +337,6 @@ static void xgpu_ai_mailbox_flr_work(struct work_stru=
ct
>*work)
>       }
> }
>
>-static void xgpu_ai_mailbox_req_bad_pages_work(struct work_struct *work) =
-{
>-      struct amdgpu_virt *virt =3D container_of(work, struct amdgpu_virt,
>req_bad_pages_work);
>-      struct amdgpu_device *adev =3D container_of(virt, struct amdgpu_dev=
ice, virt);
>-
>-      if (down_read_trylock(&adev->reset_domain->sem)) {
>-              amdgpu_virt_xchg_stop_work(adev);
>-              amdgpu_virt_request_bad_pages(adev);
>-              up_read(&adev->reset_domain->sem);
>-      }
>-}
>-
>-/**
>- * xgpu_ai_mailbox_handle_bad_pages_work - Reinitialize the data exchange
>region to get fresh bad page information
>- * @work: pointer to the work_struct
>- *
>- * This work handler is triggered when bad pages are ready, and it reinit=
ializes
>- * the data exchange region to retrieve updated bad page information from=
 the host.
>- */
>-static void xgpu_ai_mailbox_handle_bad_pages_work(struct work_struct *wor=
k) -{
>-      struct amdgpu_virt *virt =3D container_of(work, struct amdgpu_virt,
>handle_bad_pages_work);
>-      struct amdgpu_device *adev =3D container_of(virt, struct amdgpu_dev=
ice, virt);
>-
>-      if (down_read_trylock(&adev->reset_domain->sem)) {
>-              amdgpu_virt_xchg_stop_work(adev);
>-              amdgpu_virt_xchg_start_work(adev);
>-              up_read(&adev->reset_domain->sem);
>-      }
>-}
>-
> static int xgpu_ai_set_mailbox_rcv_irq(struct amdgpu_device *adev,
>                                      struct amdgpu_irq_src *src,
>                                      unsigned type,
>@@ -391,12 +360,12 @@ static int xgpu_ai_mailbox_rcv_irq(struct amdgpu_dev=
ice
>*adev,
>       switch (event) {
>       case IDH_RAS_BAD_PAGES_READY:
>               xgpu_ai_mailbox_send_ack(adev);
>-              if (amdgpu_sriov_runtime(adev))
>+              if (amdgpu_sriov_runtime(adev) && !READ_ONCE(adev->shutdown=
))
>                       schedule_work(&adev->virt.handle_bad_pages_work);
>               break;
>       case IDH_RAS_BAD_PAGES_NOTIFICATION:
>               xgpu_ai_mailbox_send_ack(adev);
>-              if (amdgpu_sriov_runtime(adev))
>+              if (amdgpu_sriov_runtime(adev) && !READ_ONCE(adev->shutdown=
))
>                       schedule_work(&adev->virt.req_bad_pages_work);
>               break;
>       case IDH_UNRECOV_ERR_NOTIFICATION:
>@@ -482,8 +451,6 @@ int xgpu_ai_mailbox_get_irq(struct amdgpu_device *adev=
)
>       }
>
>       INIT_WORK(&adev->virt.flr_work, xgpu_ai_mailbox_flr_work);
>-      INIT_WORK(&adev->virt.req_bad_pages_work,
>xgpu_ai_mailbox_req_bad_pages_work);
>-      INIT_WORK(&adev->virt.handle_bad_pages_work,
>xgpu_ai_mailbox_handle_bad_pages_work);
>
>       return 0;
> }
>diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
>b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
>index cd0d71737..9d89e4425 100644
>--- a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
>+++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
>@@ -483,37 +483,6 @@ static void xgpu_nv_mailbox_flr_work(struct work_stru=
ct
>*work)
>       }
> }
>
>-static void xgpu_nv_mailbox_req_bad_pages_work(struct work_struct *work) =
-{
>-      struct amdgpu_virt *virt =3D container_of(work, struct amdgpu_virt,
>req_bad_pages_work);
>-      struct amdgpu_device *adev =3D container_of(virt, struct amdgpu_dev=
ice, virt);
>-
>-      if (down_read_trylock(&adev->reset_domain->sem)) {
>-              amdgpu_virt_xchg_stop_work(adev);
>-              amdgpu_virt_request_bad_pages(adev);
>-              up_read(&adev->reset_domain->sem);
>-      }
>-}
>-
>-/**
>- * xgpu_nv_mailbox_handle_bad_pages_work - Reinitialize the data exchange
>region to get fresh bad page information
>- * @work: pointer to the work_struct
>- *
>- * This work handler is triggered when bad pages are ready, and it reinit=
ializes
>- * the data exchange region to retrieve updated bad page information from=
 the host.
>- */
>-static void xgpu_nv_mailbox_handle_bad_pages_work(struct work_struct *wor=
k) -{
>-      struct amdgpu_virt *virt =3D container_of(work, struct amdgpu_virt,
>handle_bad_pages_work);
>-      struct amdgpu_device *adev =3D container_of(virt, struct amdgpu_dev=
ice, virt);
>-
>-      if (down_read_trylock(&adev->reset_domain->sem)) {
>-              amdgpu_virt_xchg_stop_work(adev);
>-              amdgpu_virt_xchg_start_work(adev);
>-              up_read(&adev->reset_domain->sem);
>-      }
>-}
>-
> static int xgpu_nv_set_mailbox_rcv_irq(struct amdgpu_device *adev,
>                                      struct amdgpu_irq_src *src,
>                                      unsigned type,
>@@ -540,12 +509,12 @@ static int xgpu_nv_mailbox_rcv_irq(struct amdgpu_dev=
ice
>*adev,
>       switch (event) {
>       case IDH_RAS_BAD_PAGES_READY:
>               xgpu_nv_mailbox_send_ack(adev);
>-              if (amdgpu_sriov_runtime(adev))
>+              if (amdgpu_sriov_runtime(adev) && !READ_ONCE(adev->shutdown=
))
>                       schedule_work(&adev->virt.handle_bad_pages_work);
>               break;
>       case IDH_RAS_BAD_PAGES_NOTIFICATION:
>               xgpu_nv_mailbox_send_ack(adev);
>-              if (amdgpu_sriov_runtime(adev))
>+              if (amdgpu_sriov_runtime(adev) && !READ_ONCE(adev->shutdown=
))
>                       schedule_work(&adev->virt.req_bad_pages_work);
>               break;
>       case IDH_UNRECOV_ERR_NOTIFICATION:
>@@ -628,8 +597,6 @@ int xgpu_nv_mailbox_get_irq(struct amdgpu_device *adev=
)
>       }
>
>       INIT_WORK(&adev->virt.flr_work, xgpu_nv_mailbox_flr_work);
>-      INIT_WORK(&adev->virt.req_bad_pages_work,
>xgpu_nv_mailbox_req_bad_pages_work);
>-      INIT_WORK(&adev->virt.handle_bad_pages_work,
>xgpu_nv_mailbox_handle_bad_pages_work);
>
>       return 0;
> }
>--
>2.43.0

