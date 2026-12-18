Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E14B6606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 21:35:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eCzhfnhn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79A2510E626;
	Fri, 18 Dec 2026 21:35:20 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010058.outbound.protection.outlook.com
 [40.93.198.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 664C410E4D0
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 21:35:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iQ1rChUQN2Sxaf1xUgI9F+OOmi40fSkJKTF8l68ePIJc7xwFFkChXp7F756DZTHAQwPz4Sxu+LyZHqHb9GTuxQP/32ixY+5fa9/0Ah71UlxVG2BHpHP9TSEH4v3vB/LXozqdLW9ARXYbTOTPNRtYFt69po56gdsPkWG8SGoTvkgxLJsi1QaHAcl4jIwwc6lqa4NpKCElyb3fMHdU423g1isXnzJR8l1qBaHzDRULnFjkSxAX4zBYz8qo75OWHio815VSyYFW+V6O1p1gk0DluXvEGkIvEyWyGQdOTneBw5Y5YUUKR3oM8yushmJPfntB5/WgZEgdrHxJnMTfjgDpGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4GupCFf0+bQpuqlBSPma5RGxYt+assqtLyj6zBQE4+s=;
 b=Kc5L1vzE9hiBUKKgf9PpCRya2HOLpdYuKQ6m52pp3Ehwryzbsr1kqC+1Ehp2yzqKr6GBAofk2vxtCTSQBMUro50M1eeiXGHdc+0L82wQPZTfXTykSG7Y4RUV8GSp+7YYcn+mfjeGzfO4Q2647JNG8xxxk7liN09LO93SmdbwRqYZBHijIF1uSd2XaUxBDuNnUTfANLnv1b+dZzBa0+tHv2GD0wr0APVFBW/VMz2aBV8wRT17kRfpyQ8NXiTvSbs5KfHzS/CsBKDV2OuIpwU3RnOjJ+FBYMaaBNmVuyIR9aHIy31O3bvqpk/QU3Bfgj6eLvyU8BSkg/RZjdIjye2Y4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4GupCFf0+bQpuqlBSPma5RGxYt+assqtLyj6zBQE4+s=;
 b=eCzhfnhnrRvivuU4RS96FX+hjwhRVA9p5Z4+m0BrA5p9yIn5hTqqmqsp9zvE7tPgmXQy1ycQUQ3pLIJMKwQ3oJtDIL8RLxNfp7812/2nhkFc9TQb/ebFZ/S/nrki+xju4lAJ3tqEOk6ZruzpaysvzhmA6j+o3MBgJpECtWh+MXI=
Received: from PHXPR12MB999256.namprd12.prod.outlook.com
 (2603:10b6:510:3ca::15) by LV2PR12MB5967.namprd12.prod.outlook.com
 (2603:10b6:408:170::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 21:35:03 +0000
Received: from PHXPR12MB999256.namprd12.prod.outlook.com
 ([fe80::9cc3:e12c:d992:4ce4]) by PHXPR12MB999256.namprd12.prod.outlook.com
 ([fe80::9cc3:e12c:d992:4ce4%3]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 21:35:03 +0000
From: "Joshi, Mukul" <Mukul.Joshi@amd.com>
To: "Ba, Gang" <Gang.Ba@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: "Deucher, Alexander" <Alexander.Deucher@amd.com>, "Russell, Kent"
 <Kent.Russell@amd.com>, Claude <noreply@anthropic.com>
Subject: RE: [PATCH] drm/amdkfd: Fix bad queue not removed from MES when reset
 fails
Thread-Topic: [PATCH] drm/amdkfd: Fix bad queue not removed from MES when
 reset fails
Thread-Index: AQHdjy5HukgKtR8aEEGBQlSBbk0lzbdjUIPw
Date: Fri, 18 Dec 2026 21:35:02 +0000
Message-ID: <PHXPR12MB999256674CE54219193917A212EE5C2@PHXPR12MB999256.namprd12.prod.outlook.com>
References: <20261218202719.339104-1-gang.ba@amd.com>
In-Reply-To: <20261218202719.339104-1-gang.ba@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-18T21:33:35.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PHXPR12MB999256:EE_|LV2PR12MB5967:EE_
x-ms-office365-filtering-correlation-id: 97850224-2bdb-4d2b-4b3b-08df5d4ec691
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|11063799006|56012099006|6123799006|38070700021|18002099003|22082099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info: J5es+C2He4ujSqG79KqjVPtiNsaNnPg8/30yn9kQEQCSlb0RVtoxrBIc2epC0QD/Jh6KXuuQ8H/vydT6OUz3+78lLC6sKsw1z5YKDxZMwo1arIQGMSAcLkpTBupS/0Hao4sYWKG7BnYoP1ge1DsQpgvwywprFeqZVOfuxfO0XYyHOQKgwS3St+ApcteLUkTDxQPN+Y3z8uZ6Sp+6DINs3Mseqs4roQdYv6ElTuDZaUzsPrck+P71tdAF8bYDkL+uxpYEmyZr51gnl7D4Q+QMowY86zoaqM7PA9bH7+D4a6kcYMBhoFI0yAHfrSHEdrqKFk/UOr8sMo/6evOPCDiE3xixxNrqSKIZ2k3LAb86Vs+HOPRdsVdhhBzb/8EaHJWly9dRQkvypBDTufttbbJ1D9ZpDeMNzNIWJtz3jKchQG4MjLk/PgymOYVb8TCUkguH8NTpANgTIekBJgaT3hufdt4IFjwCOANoZrLtOmPlwoSuXVNCU2JwqONmtwJFrEpYDyZFdi1cqCA2SYG5QLGyuDBv7BKkTOm68/3eAM5GuyL4B5rUbOGwAVHkr6FmUBhQ/lkPzsTU2EmxxcMgmeF64GjQdobOgyPpfCQBWsdn96XNdwSsYwrYDzqhiOU/WDiFEFNny54lJHLXl8sxCTb6a8FQqTpDLrJ8H6Vdvs1ndAvkO6ZtShzHArsCv20fIceGLwOe+lmz90MZBEwwthsV4wHSyj9ffTFRc9OBcTKf4kM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PHXPR12MB999256.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(6123799006)(38070700021)(18002099003)(22082099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?d0pBs95jwdxjo6m0QmtHCnyxoQp/9T8cba3TsVuSL8tuYkSkpoaiiZ91jiOV?=
 =?us-ascii?Q?6N2C66cYVlw/e2yRoE3mSekt7dlex/N7n1YVICX8KhHXGL3ITgjInlOrciHo?=
 =?us-ascii?Q?uCLoOMhh96cRwyCYjKJTK8+jlQkQjktwRbv6InNBfFYKZSMXP6HdMXvFbroV?=
 =?us-ascii?Q?q4y6hNFQGRzC9nqlq+AcoFn/mnNV2ns4R3BPpb8WpAC+/wyHHJVOiKqoLJAo?=
 =?us-ascii?Q?4xysP+/oh2vNQ9oGjR2QTocoaYtkxde4f/nuqy4rQXbhFoujnmWbwHj0pJXx?=
 =?us-ascii?Q?DFtXfrDWP5dCP2X/KiwvT0Pg9sJJmcCsW6TWJd8Y9OkBG3WO+BmzGisV29CC?=
 =?us-ascii?Q?+Ybv1niW1NEogQ+GqrMjkmXC7X38jGzJWt3ATuE2N44MrRh1Z9ozmtzTnKWj?=
 =?us-ascii?Q?+w/eE8+Jx7wtVVhQjxCkZFl/CTqFY/n9GNbqgJ4ksdSmcDQhVBJqK3iod0it?=
 =?us-ascii?Q?1o0X0C0V9ITPfg+3fazae4D5iQvuQPOFm27mca1/x417fKSbFyASsuUBSjy4?=
 =?us-ascii?Q?0teWOXEAacGh1BN/dV1R/mNj9jY6X/wF6YTMYXOkhdawO8jLjGrU6xzpZRec?=
 =?us-ascii?Q?PLSiJVMPhPmRuiqItrnmhf4Wzc1QxDHReu2kyNmydQmI0+a+IFF6jDFh6il6?=
 =?us-ascii?Q?Z1UWg//PWoxLWNJ8fjYjVQBwKx9Oyi89rfZxOna7Bx6LGZymlhv8BlhYrp//?=
 =?us-ascii?Q?D8I2LStJRA1823opBZ8vt7zyPFnaFDmaGx4XfEUUy9R9iOBso6NcliPtRg86?=
 =?us-ascii?Q?jXHbgltT8C77+tCHO8MdUYFRsabfv0Rv22vxMZq/4gf9pSqp3IlVv27/jDlr?=
 =?us-ascii?Q?OC/28S7iynNDmEifi9P5S4zyEjiTtlqstJbWhGwqB1N8H6EluuBVFyE6DxAt?=
 =?us-ascii?Q?ig687ysz5g0vb0aiGy3D7X15reYnVXKdfIzd0e9Wu6L1Ku842Mj49g5lzooA?=
 =?us-ascii?Q?4UFGElU9uf7qxif7H5cd+doagsfzAwwA7ee1TUHXmYNLvPca6jY4IvAYcgxd?=
 =?us-ascii?Q?404JnW7QEPazH9QQGEy6YeewcIFvtIKDBFQ6FKpzK6VHgLOkZs9Kh0czvY34?=
 =?us-ascii?Q?9ra3R7p4ElEQ0agReAXqiHSeZCE4hdb8OxFvZ57+ezOHr23ISajpIaGmuEKj?=
 =?us-ascii?Q?12pyZUfPz6ThWKH7zNDmQ+aI8atqDa6+zOorUPsr+ZFf4URgApiD+tMGFbgB?=
 =?us-ascii?Q?I6rFyp2eKJyaQdqI0exGpp1IyO62bxdnkh/QDfF+HYgW+CKyALsUdfTgF1BC?=
 =?us-ascii?Q?awtvyDF5BMXSiToO6YxA2RWTXES5WneSIxQb5Mfln7Iee1YjakOoCldflDCL?=
 =?us-ascii?Q?WxSX1V0Ut+6ke3BIzhxXBYyvISqsBbXVeJwou5zzcOj2+vbbAW3td2BCJSU1?=
 =?us-ascii?Q?WJR7kdrUhaFq9UR8mWayQMGJcxz1BQMSEyMB7eTVyLQTlMcTRFFoiPb7ennE?=
 =?us-ascii?Q?Lj+Srgrx+3KXB9JUXqzEG6MbhaZBG0IBDUESgMGAVlljdp5Ed1Suj1uHzu80?=
 =?us-ascii?Q?FvMenxC3Fj7tQYc/LN9bDKhQsxICUx1Rfx6Eni4TPAAb8askZN3EsCQVyhO7?=
 =?us-ascii?Q?o4NrAat1O8LYs70Ld2qwcMpvUHNaiLt/AeK0Xa80mLVPagsRoM6ZDpx+mBqH?=
 =?us-ascii?Q?J7cqxIiPeJlCfLWNO+WYecxZxSmCnwDpaB24A5FPiaZnUEIZU+jkk122NfzT?=
 =?us-ascii?Q?ChGfJfjPe3G8RuzID1+WMcuu2TFAPRZ1ZkQ08r/pRCwkvfXb?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PHXPR12MB999256.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 97850224-2bdb-4d2b-4b3b-08df5d4ec691
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 21:35:02.9542 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: R+W/RwUD7Bm+u6bzYwahBvDrsjuuNoNRey6q7kZaGsIRqLruslMl0U9dc4UVWeN6lZATUnxiL/Va5kmJq/tvew==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5967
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

> -----Original Message-----
> From: amd-gfx <amd-gfx-bounces@lists.freedesktop.org> On Behalf Of Gang B=
a
> Sent: Friday, December 18, 2026 3:27 PM
> To: amd-gfx@lists.freedesktop.org
> Cc: Deucher, Alexander <Alexander.Deucher@amd.com>; Russell, Kent
> <Kent.Russell@amd.com>; Claude <noreply@anthropic.com>
> Subject: [PATCH] drm/amdkfd: Fix bad queue not removed from MES when rese=
t
> fails
>
> When a packet error occurs, kfd_dqm_suspend_bad_queue_mes() calls
> reset_queues_mes() but ignores its return value. If reset fails (e.g.,
> gpu_recovery=3D0 or MES reset not supported), the queue is marked inactiv=
e in
> driver bookkeeping but never removed from MES firmware, causing:
>
> 1. MQD freed while firmware still has queue scheduled 2. Next process get=
s
> queues mapped under VMID 0 (kernel space) 3. Page faults requiring reboot=
 to
> recover
>
> Fix by checking reset_queues_mes() return value and falling back to
> remove_queue_mes() only when reset is not supported (-ENOTRECOVERABLE).
> This avoids redundant MES busy-wait when reset was attempted but failed f=
or
> other reasons.
>
> Also guard the is_active clear and decrement_queue_count() call, since
> set_queue_as_reset() on the successful reset path already clears is_activ=
e and
> decrements the count - without this guard, the count could underflow.
>
> Fixes: a665d09b10af ("drm/amdkfd: Pass known bad queue info to reset")
> Signed-off-by: Gang Ba <gang.ba@amd.com>
> Assisted-by: Claude:Sonnet-4-5
> Co-authored-by: Claude <noreply@anthropic.com>
> ---
>  .../gpu/drm/amd/amdkfd/kfd_device_queue_manager.c  | 14 +++++++++-----
>  1 file changed, 9 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> index b1c1a806deac..ee320459f2cb 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> @@ -3856,12 +3856,16 @@ int kfd_dqm_suspend_bad_queue_mes(struct
> kfd_node *knode, u32 pasid, u32 doorbel
>                                       convert_to_amdgpu_ring_type(q-
> >properties.type);
>                               queue_input.xcc_id =3D ffs(dqm->dev->xcc_ma=
sk)
> - 1;
>
> -                             if (reset_queues_mes(dqm, pdd, &queue_input=
,
> NULL))
> -                                     dev_dbg(knode->adev->dev,
> -                                     "Fail to remove bad queue. doorbell=
_id
> 0x%x\n", q->doorbell_id);
> +                             ret =3D reset_queues_mes(dqm, pdd,
> &queue_input, NULL);
> +                             if (ret =3D=3D -ENOTRECOVERABLE)
> +                                     ret =3D remove_queue_mes(dqm, q, qp=
d);
We call reset_queues_mes() when remove_queue_mes() fails.
I don't understand how remove_queue_mes() can succeed the second time.

Regards,
Mukul

> +                             if (ret)
> +                                     break;
>                               q->properties.is_evicted =3D true;
> -                             q->properties.is_active =3D false;
> -                             decrement_queue_count(dqm, qpd, q);
> +                             if (q->properties.is_active) {
> +                                     q->properties.is_active =3D false;
> +                                     decrement_queue_count(dqm, qpd, q);
> +                             }
>                               break;
>                       }
>               }
> --
> 2.43.0

