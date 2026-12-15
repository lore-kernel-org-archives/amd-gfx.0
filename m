Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D66606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 12:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FAwv5qkN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1BC0C10E86A;
	Tue, 15 Dec 2026 12:31:41 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012034.outbound.protection.outlook.com
 [40.107.200.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C39210E86A
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 12:31:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dUimxbwKwHQzohf5AHjUmy58Wosp5K5Eh8RUEl0QoD6yIeOs2pEaNJ5920MEviVQrKa345TZO6ginA9WOIWBwjE7kHDxq0BqcQj2BDAzFi07nQLbS6HTu3AUUdgmywZMI19/Ds20/knLSI+mGMYuJ3C4USeR7jreijPQKPyXz5vdZMJXsrcsW9kIJJP87tuwN8INXjWBV1SWeznfvGGL45rbe2/wN2422Gm4xMZCKO8fN2L7fCrxzOth2q0aPSQeMF5Ls0WM4czY9ZA144d0RKqp3gS6fOZWEiUAo2QbSwxZ+D4ByGwONG/z/RpWuNLZRyctBvSIyN/xbfsydsRMjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=USY2jAEpZz2HpJYGAA9n1Du2wd5yGcgRwXzQ822/lxU=;
 b=sKK7tH4eslpcTNqJpLG21nYl71om2V5FQEMW88PAsF0xYuvHRE6BOxRTFr7cuXnbYRzPvZwV7krDRefFmRsOzhOoJFppdTipqCEQD2Pba12ZrrakzLojz/7eIxy566MOTY+JuemRhd2efxkthJsfwQpgJD+4tey7M9HqSdUmZiBdDmFiti5+DS43s7qAC/2pTQucic63iZUPoqu6g7jkn1QwMCF7H/HFiJCr8gIqC642ZreeUCKvx+UkAp4/Kwh2VSdAHB50LErUMfhDKJN0wlagyCroZ36ZmaBf5oRMQ9KSClx/yekFdW9ZCN33QofwlG5yxGkxzhM4rJyR5ayp7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=USY2jAEpZz2HpJYGAA9n1Du2wd5yGcgRwXzQ822/lxU=;
 b=FAwv5qkNzxkNf4P9ib9wydcIJKwS3iXqZ5MLxWAEGqwPVxq6M2HSfVf+nAxoLe2KzI/j3qU97knM72v0ZiF2Rjgu18EV7rwVUUukF9VIGxMII9hazqDd947O/k72Q9OPHKiJFRFDjgdSTBd6hQgCLCgskURKToSuSPMqQHv+Ryc=
Received: from MW4SPRMB0025.namprd12.prod.outlook.com (2603:10b6:303:18f::13)
 by DS7PR12MB6190.namprd12.prod.outlook.com (2603:10b6:8:99::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 12:31:29 +0000
Received: from MW4SPRMB0025.namprd12.prod.outlook.com
 ([fe80::8743:fbd4:589c:9ed3]) by MW4SPRMB0025.namprd12.prod.outlook.com
 ([fe80::8743:fbd4:589c:9ed3%6]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 12:31:29 +0000
From: "Liang, Prike" <Prike.Liang@amd.com>
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>, "Deucher, 
 Alexander" <Alexander.Deucher@amd.com>
CC: "Pelloux-Prayer, Pierre-Eric" <Pierre-eric.Pelloux-prayer@amd.com>,
 "Khatri, Sunil" <Sunil.Khatri@amd.com>
Subject: RE: [PATCH 2/2] drm/amdgpu/userq: implement the queue status query
Thread-Topic: [PATCH 2/2] drm/amdgpu/userq: implement the queue status query
Thread-Index: AQHdi6hcpGqwLdq8EE2jXZB9e6iZ7LdeCFJg
Date: Tue, 15 Dec 2026 12:31:29 +0000
Message-ID: <MW4SPRMB0025C053A38E956FE8C09F2AFB5F2@MW4SPRMB0025.namprd12.prod.outlook.com>
References: <20261214085122.1146437-1-Prike.Liang@amd.com>
 <20261214085122.1146437-2-Prike.Liang@amd.com>
In-Reply-To: <20261214085122.1146437-2-Prike.Liang@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-Mentions: Alexander.Deucher@amd.com
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-15T12:28:41.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4SPRMB0025:EE_|DS7PR12MB6190:EE_
x-ms-office365-filtering-correlation-id: b161b1be-21b8-471d-4540-08df5aa7584a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|38070700021|10067099003|261026140227099003|261021121427099003|261026121527099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info: v8eA3Sx17piNEP1lxJFq9RbrKPM7Q/JYagwTWmkAtW2Eu9fsRlzNXMmY4piYGHurfXtGLf0MhG7xOuvIzujgponVisaGLvDJV94sVkPGC15mGoHPAbcv51YYDAeNVbp1lvyk5Cvkh/J+j1MzEniU7Pg36rui9oR2nyFVhdgIFLRyeu80AEwoLdlbTms4oomAJcbzaGf+ZqJEcirfauCleGRAdk/MXW+UzyjtjayM89mo9P7H8bwi4PFbL8ckVU/Rqda6Jv/4CQPPh/JYzXpCu78zspm511uU/umYIot9LYKUfa3FM/wBeAQ5kRzj++wS16gacKcc/IjGmC4o8Cgqg05kCPXwxfOK0/pebPg28HCVw0wdIGotoWEoOXu2LbSNltqY1LyghYZjf1oYbWDWcjwvt3v0h0XcGKRbMGGtfZrZnm65LyA+a9Njt94zhmUHi3mi0WP7AgGPbKVnJsvZ+aItnh98gJBKzAStiVd/WIYB8NYEn0bSymlm/87/SjEr4ySbHD+EC/xafM9jlchWqMtIsNharSuuy2J6InAJ+IoeBNM7mhi/tJi/o8RgaFX8HEEdRDMGDW73eNSxNan2bE2Phm4w6IQ0mRKUm8MHpnNV1LdLdaW+fFuHPkU1MC3FkKsmvUAuMpxZV2hxaEnRAx1yB04pK3aszwtkxYM01o0=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4SPRMB0025.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261026140227099003)(261021121427099003)(261026121527099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?4Xsshu8I3TKPK+oNe4BOIk3Q5qvfmrwLeHVPI+VnvQFIK2z1aIDQFfP7ZIBj?=
 =?us-ascii?Q?mt4gkyOXHKEZ+japYLZG5dWnFoMSeJi8OtpSkMjNi4hgEkEsPPU/R6Lx4t3n?=
 =?us-ascii?Q?ogPmTopHA5HOaxeUqmBwd/yV/RazjfsTN4PCHL4IUGdpI/I9keqsb6hL2chG?=
 =?us-ascii?Q?zJBjzjRdnrWlUas0Ft9xoooep0x9Uz7mjg8A2K9AeYJS7zRE6KI93iNtHGls?=
 =?us-ascii?Q?pHlelM81WlERNRn1f9qgv/Nq5o3JCVZfN1rlsu82y4st95AznauCE6A3tW6X?=
 =?us-ascii?Q?MTpQHdyhOZy9J+6D//vClCZdAD2lDHH+rRzXHS/CKSBl5BEo1TStvaw8Ee0G?=
 =?us-ascii?Q?fdumK7Fvp+kgUrhLxUlC4hrjxIvGTTk/O+9thmriB0fKK0iDMvj9YtfrZMo0?=
 =?us-ascii?Q?JIYj7gumXep40rKi6vQtSShcO5HrSfF74+CLebA5cbKJMAVLi/xeKFyr6daR?=
 =?us-ascii?Q?ljHAfVowdFY4pl4dTzb1JCHnUQo86pc9uK3onT/LzfVbfEGl/zAa4Rk7nqiU?=
 =?us-ascii?Q?+a3CaAJ9hA+eCqgw0+KAFpHrCtxwJBZd2mklm8huVcPFaLUjcHvHFOSD7YfX?=
 =?us-ascii?Q?mdQ31x3dthGyqDK5ByNq+Vz+BRC1mPuvshInJ4uZgt+i0pZfnkPC2N3EdMVH?=
 =?us-ascii?Q?05J/9A46Mz6V/uTTw5VuHjY2s2zTyr4O6zt9KhIxUTqCwAWXhcJjakPdOGSM?=
 =?us-ascii?Q?FyFEE0IPwmD1FrVjaG2sdFzaOZnG0nm7C1eAAZiELJV6byUnJ2jYpeIVwKJ0?=
 =?us-ascii?Q?pLohftA2bB8iOVayMHjzkqCKGNXpWOzu7KcAdAfdgZrPRpJqmR5qlzouSS0V?=
 =?us-ascii?Q?cdN3eWP4PHZGMm70hLrJavBYIiD3V+OG/IQuaiv9UBvVESG0vWzDIk8RfKcl?=
 =?us-ascii?Q?mMcZwJoFGRCzNs3TOrclseNStS6FBx1QR5BwsdO+5Dgb3LOZ2jrpSSHAn5DI?=
 =?us-ascii?Q?z8qoPzdzvCzbZ1k3Sgls7J/Ii/prC4pelKZNfiu6lRKaAC5pXwLlaWTMKINw?=
 =?us-ascii?Q?g1UmSRUDCwIWjN8mOfE8sBESRiq89u1k+ZBuTCv7pL4h9YghoggSfzBcTRNi?=
 =?us-ascii?Q?JD19tWPvAEVhHVnG1oE895h1+61xknhOSpN+EOVE5WC01D4lFZvRJdSnzllh?=
 =?us-ascii?Q?/JOz4UB3wGXFfa/yCPP5AeGawjnc3YIWGDTTveBxwzg5RvFn1XnZIVQOtV0w?=
 =?us-ascii?Q?sEusaLqknfCAG6oIAzrq4sQ+RXovzrwyhUzWaUm2S18n/ptyRbC4T6oNIutU?=
 =?us-ascii?Q?vgIMXEypGH6mLZeccY9OveBgXfKbQZtUf6yp8IX1ecFL80YN/hxATQ1nWGKf?=
 =?us-ascii?Q?EfoToQCEj9kG43G7d01b7ySTnnD9nVGLZweppP4ul58lpwVMWZzGi1VHy6NS?=
 =?us-ascii?Q?JY0rJQl4dcD7x15N5Z7qByZQdK+/sphLMP6M3hYLLmxVBbo8TGulMVJv69Nu?=
 =?us-ascii?Q?OLgn5lOGCRjlPd4EcHuyap6BB9TTp+Y4hkvMY429D318q0GRtxXvGh+rTggM?=
 =?us-ascii?Q?+QD7bJAFzA75s6fn4CbDO1BZyrl0vVaI9mrG9OglOKkXoSTe3CJnaRG9KaAN?=
 =?us-ascii?Q?/6Gam1zZpX1d4OjTkISY7JIWjKZNABn/ANvFC3w8RiYpH4ym5UOSuFw/tIug?=
 =?us-ascii?Q?4pCq2k5pO37Cdy2QXZoHj9zDpz9DlYH9Ho1S6i1DjJyQij5bGNICnlz2X4Mu?=
 =?us-ascii?Q?Xug0p4RLLhAIFPMSNWSAC8RWFJrHSxTRP5uL0Co5HIK5xOK0?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4SPRMB0025.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b161b1be-21b8-471d-4540-08df5aa7584a
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 12:31:29.6652 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: L0/rchAQ9WV0sEpUUPeDQZs67jmZCiOUleyUsDlrNK+UV5M4AkxWN6xpVL9km6ce
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6190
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

Hi @Deucher, Alexander,

Could we cherry-pick these patches into drm-misc-next to unblock the corres=
ponding libdrm merge?

Regards,
      Prike

> -----Original Message-----
> From: Liang, Prike <Prike.Liang@amd.com>
> Sent: Monday, December 14, 2026 4:51 PM
> To: amd-gfx@lists.freedesktop.org
> Cc: Pelloux-Prayer, Pierre-Eric <Pierre-eric.Pelloux-prayer@amd.com>; Lia=
ng, Prike
> <Prike.Liang@amd.com>; Deucher, Alexander <Alexander.Deucher@amd.com>;
> Khatri, Sunil <Sunil.Khatri@amd.com>
> Subject: [PATCH 2/2] drm/amdgpu/userq: implement the queue status query
>
> Save the VM generation at queue creation. Report BROKEN if the queue is h=
ung,
> has an invalid VA, or its saved generation differs from the current VM ge=
neration. Set
> RESET_IN_PROGRESS whenever the device is in reset, including when the que=
ue
> is still usable.
>
> Validate the query inputs like a queue free and look up the queue by ID u=
nder
> userq_mutex. Drop the queue reference after unlocking because the final p=
ut may
> destroy the queue and acquire the same mutex.
>
> Link: https://lists.freedesktop.org/archives/amd-gfx/2026-September/15342=
2.html #
> Mesa design discussion
> Link: https://gitlab.freedesktop.org/mesa/libdrm/-/merge_requests/487
> Link: https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47411
> Co-developed-by: Alex Deucher <alexander.deucher@amd.com>
> Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
> Reviewed-by: Sunil Khatri <sunil.khatri@amd.com>
> Reviewed-by: Alex Deucher <alexander.deucher@amd.com>
> Signed-off-by: Prike Liang <Prike.Liang@amd.com>
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c | 39 +++++++++++++++++++++++
> drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h |  1 +
>  2 files changed, 40 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> index 902be400d2b7..783459f1c841 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> @@ -726,6 +726,7 @@ amdgpu_userq_create(struct drm_file *filp, union
> drm_amdgpu_userq *args)
>       queue->queue_type =3D args->in.ip_type;
>       queue->vm =3D &fpriv->vm;
>       queue->priority =3D priority;
> +     queue->generation =3D amdgpu_vm_generation(adev, &fpriv->vm);
>       queue->xcp_id =3D (fpriv->xcp_id !=3D AMDGPU_XCP_NO_PARTITION) ?
>                               fpriv->xcp_id : 0;
>       queue->userq_mgr =3D uq_mgr;
> @@ -841,6 +842,37 @@ amdgpu_userq_create(struct drm_file *filp, union
> drm_amdgpu_userq *args)
>       return r;
>  }
>
> +static int
> +amdgpu_userq_query_status(struct drm_file *filp, union drm_amdgpu_userq
> +*args) {
> +     struct amdgpu_fpriv *fpriv =3D filp->driver_priv;
> +     struct amdgpu_userq_mgr *uq_mgr =3D &fpriv->userq_mgr;
> +     struct amdgpu_device *adev =3D uq_mgr->adev;
> +     struct amdgpu_usermode_queue *queue;
> +     int queue_id =3D args->in.queue_id;
> +
> +     mutex_lock(&uq_mgr->userq_mutex);
> +
> +     queue =3D amdgpu_userq_get(uq_mgr, queue_id);
> +     if (!queue) {
> +             mutex_unlock(&uq_mgr->userq_mutex);
> +             return -EINVAL;
> +     }
> +
> +     args->out_qs.flags =3D 0;
> +     if (queue->state =3D=3D AMDGPU_USERQ_STATE_HUNG ||
> +         queue->state =3D=3D AMDGPU_USERQ_STATE_INVALID_VA ||
> +         queue->generation !=3D amdgpu_vm_generation(adev, &fpriv->vm))
> +             args->out_qs.flags |=3D
> AMDGPU_USERQ_QUERY_STATUS_FLAGS_BROKEN;
> +     if (amdgpu_in_reset(adev))
> +             args->out_qs.flags |=3D
> AMDGPU_USERQ_QUERY_STATUS_FLAGS_RESET_IN_PROGRESS;
> +     mutex_unlock(&uq_mgr->userq_mutex);
> +     /* The final put may destroy the queue and take userq_mutex. */
> +     amdgpu_userq_put(queue);
> +
> +     return 0;
> +}
> +
>  static int amdgpu_userq_input_args_validate(struct drm_device *dev,
>                                       union drm_amdgpu_userq *args,
>                                       struct drm_file *filp)
> @@ -898,6 +930,7 @@ static int amdgpu_userq_input_args_validate(struct
> drm_device *dev,
>               }
>               break;
>       case AMDGPU_USERQ_OP_FREE:
> +     case AMDGPU_USERQ_OP_QUERY_STATUS:
>               if (args->in.ip_type ||
>                   args->in.doorbell_handle ||
>                   args->in.doorbell_offset ||
> @@ -962,6 +995,12 @@ int amdgpu_userq_ioctl(struct drm_device *dev, void
> *data,
>               break;
>       }
>
> +     case AMDGPU_USERQ_OP_QUERY_STATUS:
> +             r =3D amdgpu_userq_query_status(filp, args);
> +             if (r)
> +                     drm_dbg_driver(dev, "Failed to query usermode queue
> status\n");
> +             break;
> +
>       default:
>               drm_dbg_driver(dev, "Invalid user queue op specified: %d\n"=
, args-
> >in.op);
>               return -EINVAL;
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
> b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
> index 9878ee038500..bc763da006bd 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
> @@ -82,6 +82,7 @@ struct amdgpu_usermode_queue {
>       struct dma_fence        *last_fence;
>       u32                     xcp_id;
>       int                     priority;
> +     uint64_t                generation;
>       struct dentry           *debugfs_queue;
>
>       /**
> --
> 2.34.1

