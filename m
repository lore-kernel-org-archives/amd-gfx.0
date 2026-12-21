Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F207606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 14:36:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pn49UP8s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 393EF10F6BF;
	Mon, 21 Dec 2026 14:36:02 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011061.outbound.protection.outlook.com [52.101.52.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BFA6410F6BF
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 14:35:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dcNrzpDhOBYzpB/pSc890/YKmoc7yb7k4xTaK++JpvQzqX/x+vBRJLEAl2yxPIiaxEc7Cwe7X3kQSnrNunrtXsyARyT1y7brrVibI7z0f9mZYvAs6vbYrJrAcH/hJeV7X9dOiSy91NPtxGAjQMNgZ0Iy3Gd5KgE8adJ+WsrkgJQ5395ZJQLtykcR8glYPR+BmizzSypku5jL9H/mVbwN1kE6/mGlRncR026Ko4JFIg0SfsRi32VbLFN8rUyljQe6CTsieM3k0R0lA8bfBIE/NDhyE/VGNgb3IkyfiaHzbItj837fp2HKfcgexOCM7939NjHBLIxhi6QvVwnL+x/XbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7nB5WaiM0UmbrvzGJxalxsdKijquPZv5tQfaOAjc028=;
 b=QKC2KCg/j+wQZWH5IN3Y8b52rNnxagSx3Utrs8g1SCFytHts1f5Lb8PTfh1aC0CghW+Ig3ZZY5XBk4Xgh9eq62dPuvHP2v1S+BBkpeTt7UxDgOQB6tp84BPyjC39riFpnGE3R+yJNzLLmQw1wgJvh60U3ByUWJuBL3j9snLKUCjSTKWO1pir1nN0cI2LClia7oOtJO7wJ0h33/qW/LCF9iy6wWSxR4rszAGreLBWrpZL96ghMqTrEx4FmwEHA+kNqu/StS6NlSsLAQs6HJd6aHd2yBcBSFdhDUJg5p0glBdIKZhlVA4EqoOaqQ0kfAwCYn3BlDrkcgR8xpdfZIsyOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7nB5WaiM0UmbrvzGJxalxsdKijquPZv5tQfaOAjc028=;
 b=pn49UP8sJXg+LPZYirROvA4CZhiKD/m/wKObLVQPiRNiiOMtZcfNb2Ae0hmFsmSRirYYRuKXWHF3OvBfTc/Aohl/Qx7OqON7PSBWZNNtpu1XXrAGxdVQtOUJuSdhrqyzqDXFE4lPUR4SfNG/KwHixn5IUpuONUoI9QmFFp+ygFE=
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::7) by PH8PR12MB7231.namprd12.prod.outlook.com
 (2603:10b6:510:225::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 14:35:47 +0000
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74]) by CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 14:35:46 +0000
From: "Francis, David" <David.Francis@amd.com>
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>,
 "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
Subject: Re: [PATCH] drm/amdkfd: retry svm set attr during CRIU restore
Thread-Topic: [PATCH] drm/amdkfd: retry svm set attr during CRIU restore
Thread-Index: AQHdjjvKm0ZzLOBBjEug4J/cX7f7SrdhXs8AgAY1qIc=
Date: Mon, 21 Dec 2026 14:35:46 +0000
Message-ID: <CHAPR12MB999247CA82EA84B86F3FF2EA4BEF592@CHAPR12MB999247.namprd12.prod.outlook.com>
References: <20261217153139.1998825-1-David.Francis@amd.com>
 <sashiko-outbox-275589@kernel.org>
In-Reply-To: <sashiko-outbox-275589@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-21T14:35:46.204Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=1;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CHAPR12MB999247:EE_|PH8PR12MB7231:EE_
x-ms-office365-filtering-correlation-id: b14b5fc4-5379-4782-f9df-08df5f6fb36e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|261026140227099003|10067099003|261028144727099003|38070700021|261022075727099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|56012099006|4143699003|11063799006;
x-microsoft-antispam-message-info: IFpvZ++NjBOOrr9fdniu0WNOKFp7P6QggKnji7Yms3/SPwTTC7txWrCVbRTlKn7CsqmWLBlQ4YLJpiiiwxPiIEB06PbfRbWNEIexAd+5VQzkK8ue8AZ60EF5wzA7AuMNH0iNkKl58ridEXNidDj+LD9mro0PxTzkd0MfT9vKYbOYg+L25KOEOk35+sjeXDgo48RYwnTU2k8x9gPH0jeUbk3uQ9gHck/MUnOJ/Iuv7umCYKutHco2vCz76HxMslcC6SYs4MlF7H7mtIFeu9/wjyoZ9IW6vDkPNq7VP0gc2BdHS2oplu74YZ/0irN4e7Mf4/Qz2ZsVCPEuRRKBItcpUtx01PJl5449tkAJoZ72mo4UtYhtd+RofieafousROCXJpkuqWLVr0a+3e34UHOV//R3w5ml4hZ3X5ffaGdYYM3lO14QPZL2eLXXS5FDxnraSQ7z3nsou8JxgTb2wNb+hOtOATI5/Ifk8EN/YO+kU5M0kzfsDr+7ndZzuz77PgZ4hT/w6GX07SpIKlhhluh1hOb7ocTlz/xoPxVcOto7ASFIfuAfZEjqlMuWno85MreKCFJ8Vz8NaP88ctpyjQG7DuQyJczZpD+VxzRXjeS0QSfc9cU2HQBWsRutJgUF6IuFqFJ66GHvQPL9rXCzRyvo4w==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CHAPR12MB999247.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(261026140227099003)(10067099003)(261028144727099003)(38070700021)(261022075727099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?cU6aujKWNB31Cl4olpVArBEsOd6RP4Bx0iiEGt8hce9OQoMktypZbtTKiZ?=
 =?iso-8859-1?Q?T0FNLXUo+LsxlN2sjLWnxK2NdgrtEVaFARzidhM1NXnukm8DU7G8zztoy+?=
 =?iso-8859-1?Q?Lpv8W8q7JEIm3e3LHJCEO+ORilW4SGKBzy6kuRSSay4OkGj93kqNLycRwL?=
 =?iso-8859-1?Q?P75BXnoNwUkvN+ANZdUjIAzOoup2tfjdT9iWCAawrdPyxb+OfEX9U0wKGk?=
 =?iso-8859-1?Q?aV9GCGMjpUgCnZXM42J0CPowjTwNTbHIruqZyDYO0CVj1ojlG5rEP5PjnW?=
 =?iso-8859-1?Q?YsBKyqwz56LXuRsVbIYRMtrcOz1NNt1sJvAuUyf0QFZsYckvFvj6awh+nr?=
 =?iso-8859-1?Q?czyAA+7fewtvL2rToDWePS/HhCuObTXaxNZONs/1NiZD6K12etSi/UPpah?=
 =?iso-8859-1?Q?PQt9hZ6qcTkSgwj4a+WXMGOP1bc7969994VnRprq6pbjeMKlj1nEO30Li9?=
 =?iso-8859-1?Q?AKBs4MYHcbhyN6DEg6RZ3ptXbPh//MCK1AtLz1NewA/HOOrvMZPFhY2GOE?=
 =?iso-8859-1?Q?laHgEIxz+GHcIJNiIGwezasV9SjpguhaIYB4RLi3c9y/cCr0ppsWsgZxH+?=
 =?iso-8859-1?Q?++kxOZ7kQ6TJTw31FurMwmmm71nNaJSwFVeOwjZ3CYjrEg+BbvPW9rDj8l?=
 =?iso-8859-1?Q?NGUUsxOyjxVY1Xk4cWBds+qN55zOYFbsp64ind2fBUyleppsyozhyh/zUn?=
 =?iso-8859-1?Q?ABPlOZXTrJcOc6weY39jXhuXFrCZ3HQajTX/2MFOWktKfBhnpQ8WdVKRq4?=
 =?iso-8859-1?Q?NUyUsLxwwcir+dmIy3jD7okaPaKHRs6gCUcRGZ75EcSUAuGyOobIbBYG20?=
 =?iso-8859-1?Q?v6YisM7QnpmbOoe+XBwRJV97NJWJWxHeibXv1Z2ZgOxWqkUihCpIOf2nUg?=
 =?iso-8859-1?Q?VnIYngTLYyfWYfVWo0RAtxQbce23AgoGxZlIbdNiQxhlLXkG67X9QO08OS?=
 =?iso-8859-1?Q?G98jGrkN5MsdnNUs6O8e0Qa1ocEBRyWORNTNKsENWfVFMS4XCbgImt8UDz?=
 =?iso-8859-1?Q?x9VsTNAV7ed6LdRDsf/WDkZbEzWH6XaFruqmfOgiXcOzJHvwTSkcrsNf15?=
 =?iso-8859-1?Q?tbdrkeeRPS3BGV7fXbN5Yt9v7cQqssZpCHMQWwmM9gq6UhhMEtTrDgFUm3?=
 =?iso-8859-1?Q?hCJsAu/DKAN6xLylsTuNdqEdVYCu8vPRcMwsb3y+ODilU9QdQBXmRfsLn8?=
 =?iso-8859-1?Q?JKm/+pd3GEu/BeRTyoge2YYHiT/ly+Z9SgvwVHbgbkB6Hdw5mZ0nurhEl+?=
 =?iso-8859-1?Q?4kEuN4t/ETmQ/n5vs/WxNfoDBUOj+XLp6Egvx82hHyF4Uld41GYkcl0MX5?=
 =?iso-8859-1?Q?BR3gcUnf3dUbn8BXvU6BtCREVzAWmEG4UynVCNDJikY7glCjRbm/4YUBIF?=
 =?iso-8859-1?Q?DP5eqYhXc0s3osblSjaK7kaavFS85nOQyo9sU1duDxnI+o9ztTCxgQUpKB?=
 =?iso-8859-1?Q?wlsE+fDAqU3U0Slgbh7GOSdJOQvB5yIjIPjAYSst1eg76sJclTOsTMMIuB?=
 =?iso-8859-1?Q?J9U5u37yi6thgceiQsy4Mrlw1G2ERToYXp8NfZRJ7zRGDbjqFo3o2jvoTl?=
 =?iso-8859-1?Q?zQFJ3y8cUhglXzrIW7ww6lQoFgWB8pQud67z9M0y3eYSjJeDhMHW7IAB8i?=
 =?iso-8859-1?Q?p8bAKAn+BN6JO1EIcfwTloMQKh3IsFiVyoo4SNA+PvnRXOANGcSxnHrkoQ?=
 =?iso-8859-1?Q?qOSAToBLu/qc7VbBIy1D5yMhrgT96o3k+eMwA6qGWB6rR+PuSteJmAGuFe?=
 =?iso-8859-1?Q?t6JtI3V+gUAM4471H03uJQe+r1ytTQCBwwNJNb7tS3a18c?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999247.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b14b5fc4-5379-4782-f9df-08df5f6fb36e
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 14:35:46.6112 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: v+BPKRYFoo3NRkY1UiF8KQhD3GvG6tF5qBBc/nUvDgOtHupcG0hc1Hh2SonO7Ioh
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7231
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>Can exhausting these 3 retries silently drop SVM ranges if userspace
>retries KFD_CRIU_OP_RESUME?
They could, but userspace does not retry KFD_CRIU_OP_RESUME or
any other CRIU ioctl - it just fails.

David Francis

________________________________________
From: sashiko-bot@kernel.org <sashiko-bot@kernel.org>
Sent: Thursday, December 17, 2026 10:45 AM
To: Francis, David; amd-gfx@lists.freedesktop.org
Subject: Re: [PATCH] drm/amdkfd: retry svm set attr during CRIU restore

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdkfd: kfd_criu_resume_svm() frees metadata on -EAGAIN
  retry exhaustion
- [Low] drm/amdkfd: missing Fixes trailer for commit 2a909ae71871
--

commit 04d6b40e9efda8d9a790205e5adce32ede649bfd
Author: David Francis <David.Francis@amd.com>

> drm/amdkfd: retry svm set attr during CRIU restore
>
> svm_range_set_attr can return -EAGAIN if it is called while
> another svm operation is in progress.
>
> When this is called from the svm ioctl, userspace does this
> retry, but when called from within the kernel during CRIU
> restore, there is no retry
>
> Put a modest 3 retries into the CRIU path
>
> Signed-off-by: David Francis <David.Francis@amd.com>

[Severity: Low]
This looks like a bug fix for CRIU SVM restore.  Should this include:

  Fixes: 2a909ae71871 ("drm/amdkfd: CRIU resume shared virtual memory range=
s")

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/a=
mdkfd/kfd_svm.c
> index 3356894ded960..3517bf3f3e1b5 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c

[ ... ]

> @@ -4239,11 +4239,19 @@ int kfd_criu_resume_svm(struct kfd_process *p)
>               set_attr[num_attrs].type =3D KFD_IOCTL_SVM_ATTR_CLR_FLAGS;
>               set_attr[num_attrs].value =3D ~set_flags;
>
> -             ret =3D svm_range_set_attr(p, mm, criu_svm_md->data.start_a=
ddr,
> -                                      criu_svm_md->data.size, num_attrs =
+ 1,
> -                                      set_attr);
> +             for (retries =3D 3; retries > 0; retries--) {
> +                     ret =3D svm_range_set_attr(p, mm, criu_svm_md->data=
.start_addr,
> +                                              criu_svm_md->data.size, nu=
m_attrs + 1,
> +                                              set_attr);
> +                     if (ret =3D=3D 0)
> +                             break;
> +                     if (ret !=3D -EAGAIN) {
> +                             pr_err("CRIU: failed to set range attribute=
s\n");
> +                             goto exit;
> +                     }
> +             }
>               if (ret) {
> -                     pr_err("CRIU: failed to set range attributes\n");
> +                     pr_err("CRIU: ran out of retries setting range attr=
ibutes\n");
>                       goto exit;
>               }

[Severity: Medium]
Can exhausting these 3 retries silently drop SVM ranges if userspace
retries KFD_CRIU_OP_RESUME?

The loop retries immediately without backoff, so a concurrent MMU
notifier invalidation (such as page reclaim) can keep
amdgpu_hmm_range_get_pages() returning -EAGAIN across all 3 attempts.

Jumping to exit then frees every entry on svms->criu_svm_metadata_list
while still returning -EAGAIN through criu_resume().  If userspace
retries KFD_CRIU_OP_RESUME, kfd_criu_resume_svm() sees an empty list and
returns 0, letting criu_resume() resume queues with those ranges lost.

Unlinking and freeing each criu_svm_md entry only after
svm_range_set_attr() succeeds would preserve un-restored ranges on retry.

--
Sashiko AI review =B7 https://sashiko.dev/#/patchset/20261217153139.1998825=
-1-David.Francis@amd.com?part=3D1
