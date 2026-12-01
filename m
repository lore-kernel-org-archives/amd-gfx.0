Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3456606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 02:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IU6atGBi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 50B0210E02E;
	Tue,  1 Dec 2026 02:24:00 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012044.outbound.protection.outlook.com [52.101.43.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92BF110E02E
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 02:23:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oyu2Ze6h4+8+BnqswV4EqXxhBWN+5UXpBxDgZfMRnixDgvMthrV/YuFxIeXlJU6sL5jKn4st1WTF1I93fWnDQ8U5t77Bg76TnuLrKvvU4felM4Lu/UIqa1RV0/6QgMHoQexAT8qOZi93Azl8NwiqoCyA/i9aL/9eSDXlHQvwKxiu8jqb7LZeF47VSHVYYot9aRWUi7/V+kcuN3cpxshfBHSunmSO0Wlp9MwElyqwOWzKOUMfHtcI0JmDPlwFR9T2+5i6yTVkXWhS+JlBQA8P6IGdv15VE9VhvZrxyHH5MhYJ/GaQzwO8G8wC9rk4Xr8KEjj03EdRAdjpct1HKD3SxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2oGtybWm9Flp0WU0Ba2Z6ERI3MYRmk2JMWLPGAbl4fo=;
 b=qbTQaBUD10BbtsQXsJnzzc4oZ1hIIHwO2p0JwqyXPyAMsTiI6uy6HsVbSgM1B7cJUw+c2zpBokI14CNG42iTL5LqPSKUwYZarrgVm9h0M+j/OTiPYc/OmOz0EdSTNcDeT8wBJU8uboBfuPAMdX/6S52AuFVoQzfAne6G5md7sFL2k/wO1qGJhQldWH2Uswif30WqKz+MbRxYmP9kXtftdVKkB/c7RH/pJ3Gwj1630E5difTjVnjNT2PE4qdPx8rDrvJVoba9wE3GpnghyTYNcklnMyJvU3ovsoH+VmHUxOXFaPdC2tVTrFn9ls4QHS/QA4+LEK90B94bzFFH7r4X2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2oGtybWm9Flp0WU0Ba2Z6ERI3MYRmk2JMWLPGAbl4fo=;
 b=IU6atGBikkLqwkthULBfPPdMIifsFIZxTp0T5fbq/bWfyUdO+BHUZ0iM4BjNtzRsWc9vPQftVkv8rxcp0Hd5aB7ipCXdwOUpVBueWupcT52CF6ZaRFwTulP8QodXj2aTHzEcOAbbcZrhuQADiF0InjXzFm2AfSrN4EpVDP18XOE=
Received: from DM4PR12MB5152.namprd12.prod.outlook.com (2603:10b6:5:393::16)
 by BY5PR12MB4274.namprd12.prod.outlook.com (2603:10b6:a03:206::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 02:23:51 +0000
Received: from DM4PR12MB5152.namprd12.prod.outlook.com
 ([fe80::8874:ea43:ba4a:e73d]) by DM4PR12MB5152.namprd12.prod.outlook.com
 ([fe80::8874:ea43:ba4a:e73d%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 02:23:50 +0000
From: "Zhang, Jesse(Jie)" <Jesse.Zhang@amd.com>
To: "Zhang, Jesse(Jie)" <Jesse.Zhang@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: "Deucher, Alexander" <Alexander.Deucher@amd.com>, "Kuehling, Felix"
 <Felix.Kuehling@amd.com>
Subject: RE: [PATCH v2] drm/amdkfd: only fence and flush the devices whose
 queues got suspended
Thread-Topic: [PATCH v2] drm/amdkfd: only fence and flush the devices whose
 queues got suspended
Thread-Index: AQHde7W488sR7JBMBEmoV/8dszRHB7dHfoiQ
Date: Tue, 1 Dec 2026 02:23:50 +0000
Message-ID: <DM4PR12MB51521F21206C809A91FA4B61E34D2@DM4PR12MB5152.namprd12.prod.outlook.com>
References: <20261124014659.1942298-1-Jesse.Zhang@amd.com>
In-Reply-To: <20261124014659.1942298-1-Jesse.Zhang@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-01T02:23:39.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR12MB5152:EE_|BY5PR12MB4274:EE_
x-ms-office365-filtering-correlation-id: 194ded9b-a225-42dc-0ae5-08df4f522336
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info: zvn7J+3dagoyF4xS1YG0/fxdnXoGkZfIwExX7X2kU/Yalr4J4DOVHb1fl4AQuPOBBDG35IcyTuxhiN0GGOMjKiAFuW/amgwI2bTgI6xWyuu6qg0kw2GW9G4Bc4ALmhGVu09uhdPIt4adIERI4Bqs7XEqvWGcMX4N85wQGyTjgNv/XQDtDlpZ8S7Jfe3Pq2pSDsoykDX34jZ0XG0VUyhRrVF+TMIqBlStJKk3R0jYPHWFZH8m5+ITUsyy8udaT/fzItPWw7j/Ojp4Q7e65572lc7IiHsJUI4XnwhLK9HgVVSaKrEB9nOiT59Z02uFpQHtiekHtTZXLBXQ6GTPcAt+pdjyoaNzUpdASdHAfB+md9p1JV5uvArZ5Lm3+LVMPzjuU1mQHojHIa5VvTeGIm6Kd4oCuX6dKJc8ehnAa8dWAKulX7DINheLUXlaK/j7G928EfvNRncJuHegqOA4xnVHwYys6tfJaKGNXjcn9xCIAo6WedyLWJrYltzFj9L3Q19rUNTXVuiz0GP7sOIwPK4tWIMqjrnSISDIzIQIoADEfLXMxl4hkYZA5cWcT/dXowEACUHDySZDaf6ETCWQRLNQt2e86EGbT9sjRLbJsvCNb26Ui+d0zuU3C8lTO/Fk6V/89PrSW8Y6kNeWpPyinXBqV13qAZXmQoYRJD1C4Vh3idcvgtS/cB4s8rJWCI8MQCy1pyMpe9gFV6ORracKEu9UOyGN79RwPAGAkD0hjZ7siXk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5152.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?bg0vYQXf1Zr/IwIDgiyKvUU4Ta29nV6oH+CZGnO+Ya3aoZTFy2yZHwz6Av2J?=
 =?us-ascii?Q?43qgM0feX857LV6ZE6EYICGu9sXAFh8L4B8IGbrP2WArtnlTnfXsdJOITjDK?=
 =?us-ascii?Q?AhQm47m6oGRCYVKSX7+KlbSrXiM9urm8jXZjuKidgqcvHlneOTa6MtemUaSv?=
 =?us-ascii?Q?vb1MxcU6GLqEThyQ1/lvYLZGAEU4Lfqmes8JytvPwXTelwE58FxMdPZpXYnW?=
 =?us-ascii?Q?LJfwoMK2uqYYkfn2aONW51hZVedqS12p3nedGhpxLkTySGvLFClvex4GWj7w?=
 =?us-ascii?Q?ufIkWR9+LeIx4hYGF9Q5OKzTQWbFNwBCGNGLfDZdx4qrDufRtchc5s83DenE?=
 =?us-ascii?Q?iU/1TbXpdiCPr8zAWf9bR7EquUHXcsLpJfe6qdR8naI1QDK/yPNl40PO7tTj?=
 =?us-ascii?Q?98fnaG+h/uUOPckkgz/msZMJjxPO0nFu/qpv08fMTzoob7wNXhj6Qyuy2zxq?=
 =?us-ascii?Q?jGURZxkCEzL8Ae8/gct5O1Ay46TsRSdTaQXEbcp1GUkYEoYGgzWk3XcVUH+W?=
 =?us-ascii?Q?bRvppMlaEZPp4KXB12p5gzQW1DTgTt2ZFM3AF+eFIE1gS7NAMvyf5JIF+etQ?=
 =?us-ascii?Q?VSiMzx89mVFZz0dQEeLpL6fFBvZa4d171AnQYXX8LITIazcLNJnOCfu1cWAP?=
 =?us-ascii?Q?A3XyS2cC7GVrhOuFymEqMtQ3pr6LHWRfkwwcWiKB8RT3OkQp9Yh3tk+YBf6o?=
 =?us-ascii?Q?6Eha/s5ylKMrBtu45WWvC7VcGFOMx5Cn4mqdsWjXoAyEdn7szds/MuDQ0+EM?=
 =?us-ascii?Q?cVrBE0ADEnKHIZlx30K6A2hcXR8kBtc6OjFhqsq5ODuV6AZjwV0Irtnwnm7/?=
 =?us-ascii?Q?xWWT6bboBBAY0r2aLfjobvdV5Nb3MJhC3y9YckZwUcJM6NrACzjEy/SbX+N5?=
 =?us-ascii?Q?uJ367l/FvW7wdFHGFqhVInRwwKTuwHNgNVFO1VLDr6+B3BNR8dU5Rk6ioKtU?=
 =?us-ascii?Q?dg4XqrsTwpyQhQUybb6RYPVVEa2DXuiPvUpmS4q+aFXBvWRt+K+1oGrsUwqu?=
 =?us-ascii?Q?L+UnxRcOApKk25XTRpFyw+bzKzOBLT/k49N313Y26Y++6WDWD4iNnij5UQ52?=
 =?us-ascii?Q?kdqBJ0AcxIeqXE8tg4KZTI2oGdEtxoVlkDJsVGPAt9Z29pUF7RmPlhax+RTV?=
 =?us-ascii?Q?mM6KDeF8N/hzllmDA6NvUStJy6X8YfBhZTtp3YKIIAZ075jXKPV5Nc/APdag?=
 =?us-ascii?Q?WPdIWuk7Sl5Ha8Pz/eMDUZV8ozyuVno5NDGmWpEyOP9tIfDRUKcThzeYA97V?=
 =?us-ascii?Q?iHDySrqjhor7YMBwIM1yKAxs35bdTsoMcwcAAindkhn5uJbhv6xaBGYwRu/Z?=
 =?us-ascii?Q?W7HFpf3aWZXTClg2vTiVos++z5HGp6R99yCIouaH+VINeZhKfVd4vSYYraZT?=
 =?us-ascii?Q?PCbjqXjOYPQ6whlcOA9bymNW+2k+tBWWYrsdFZzCynzBvCTg6lTJQXLZ5yOs?=
 =?us-ascii?Q?IWgIhlaTe6fc/riQoAMUaSSxJLjI8q0KsnLXLHg4vdOqHbedwbIhy2AoS67w?=
 =?us-ascii?Q?d5BnLMue2kT/3uPG4qTX7XYmy7ikAjHpaU/bjovZttz61OgofOWVu4+OmWAg?=
 =?us-ascii?Q?oFGJhEn+S/phyWMBQQKZPmyO5o4BB46QRi7Tp+mifnB2YE4qqc5Teae5gdkX?=
 =?us-ascii?Q?JcSKyLIjT0t6v7CzCWYUqaA9oLpdtveeFhkwJIq8mNT8bqu8VkfA8yZnbIfB?=
 =?us-ascii?Q?+G+4Wi9pCLCJ5mXkgwnjCny/2a0yA9SyVBmbyNurST/YcOo7?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5152.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 194ded9b-a225-42dc-0ae5-08df4f522336
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 02:23:50.6476 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: iZ7IsBAm27ufpLtRFuOsNv+f8bHEWgqo+4vJKLV5fvS6ubZYe2UQO1vTToRquNHd7rIbxY2B+J0w2QUe9Ni2OA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4274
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

AMD General

Ping ...

> -----Original Message-----
> From: Jesse Zhang <Jesse.Zhang@amd.com>
> Sent: Tuesday, November 24, 2026 9:47 AM
> To: amd-gfx@lists.freedesktop.org
> Cc: Deucher, Alexander <Alexander.Deucher@amd.com>; Kuehling, Felix
> <Felix.Kuehling@amd.com>; Zhang, Jesse(Jie) <Jesse.Zhang@amd.com>
> Subject: [PATCH v2] drm/amdkfd: only fence and flush the devices whose
> queues got suspended
>
> suspend_queues() uses total_suspended to decide whether to issue the
> debug memory fence and TLB flush. Once a queue has been suspended, later
> devices can therefore be flushed even when none of their queues were
> selected.
>
> Use per_device_suspended for both MES and HWS, and only fence and flush a
> MES device when its count is nonzero.
>
> v2: count in per_device_suspended for MES and HWS (Felix)
>
> Suggested-by: Felix Kuehling <Felix.Kuehling@amd.com>
> Fixes: ff114e705d6a ("drm/amdkfd: Add TLB flush after MES queue
> eviction/suspension")
> Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
> ---
>  .../gpu/drm/amd/amdkfd/kfd_device_queue_manager.c    | 12 +++++-------
>  1 file changed, 5 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> index b5d7d13f31a5..6381702e00bc 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> @@ -3952,6 +3952,7 @@ int suspend_queues(struct kfd_process *p,
>               struct device *dev =3D dqm->dev->adev->dev;
>               struct qcm_process_device *qpd =3D &pdd->qpd;
>               struct queue *q;
> +             bool is_mes =3D dqm->dev->kfd-
> >shared_resources.enable_mes;
>               int r, per_device_suspended =3D 0;
>
>               mutex_lock(&p->event_mutex);
> @@ -3965,7 +3966,6 @@ int suspend_queues(struct kfd_process *p,
>
>                       if (q_idx !=3D QUEUE_NOT_FOUND) {
>                               int err =3D suspend_single_queue(dqm, pdd, =
q);
> -                             bool is_mes =3D dqm->dev->kfd-
> >shared_resources.enable_mes;
>
>                               if (!err) {
>                                       queue_ids[q_idx] &=3D
> ~KFD_DBG_QUEUE_INVALID_MASK; @@ -3973,10 +3973,7 @@ int
> suspend_queues(struct kfd_process *p,
>                                               q-
> >properties.exception_status &=3D
>
>       ~exception_clear_mask;
>
> -                                     if (is_mes)
> -                                             total_suspended++;
> -                                     else
> -                                             per_device_suspended++;
> +                                     per_device_suspended++;
>                               } else if (err !=3D -EBUSY) {
>                                       queue_ids[q_idx] |=3D
> KFD_DBG_QUEUE_ERROR_MASK;
>                                       break;
> @@ -3984,10 +3981,11 @@ int suspend_queues(struct kfd_process *p,
>                       }
>               }
>
> -             if (!per_device_suspended) {
> +             if (!per_device_suspended || is_mes) {
>                       dqm_unlock(dqm);
>                       mutex_unlock(&p->event_mutex);
> -                     if (total_suspended) {
> +                     if (per_device_suspended) {
> +                             total_suspended +=3D per_device_suspended;
>                               amdgpu_amdkfd_debug_mem_fence(dqm-
> >dev->adev);
>                               /* Heavy-weight TLB flush after MES suspend=
s
> queues */
>                               kfd_flush_tlb(pdd);
> --
> 2.50.1

