Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74FCA606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 01:33:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=y2lwEska
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F2FE10E82C;
	Tue, 15 Dec 2026 01:33:09 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010066.outbound.protection.outlook.com [52.101.46.66])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 82E2C10FB58
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 01:33:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iJjQUywyUrgKuKUrp7WcNn3e4o9cBcNr2UV0os3UxZvfqMm5aBG9lSNQKGwbJRxrYPNeu3z47U74EgluC2LMwVqAEdHA56hVGFLUhNZZso0FKmUoSa2vCVQDunNVfxgk0F3Swb2WJQDe7nNgO5UpbzY7NZXT3XKuIlglUB9mS/X8DYVhWzQDxzqCKhINNIhGBne3JISx7ePpDSbZB7qmNSyNhxAraZopIQ+Yr+9VX32PQcOwOpEefoYRkxtrvPveo9oTkYiMG74KTw/iE2AJw35M0tPaEmVCQCZBkfAy2qzkpH5JX7PqTM2ukKtgnCvzlPsa42hSJ5qNjS1mUxDxAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x0IHAzpiQihiJrfRkZ8tj94fFA4Cx5TdLGbvb1cEtxg=;
 b=Yk9j589haJOGCDFKzWF7MV5bCp0VziFtCGpxExlrRxhu8x8m2tJaNbZuF9bPLqG3ppEV7+WvH5vh8KpW23T2vOBRHc0Fh6/+B8z1mzkPXlrFC+8ySIi2uCdvQqoDNJ8D1b+OWUuAoXhLyoiKS8xVbLIhjOAIMc1xXXMyAZdrpQmTDvCcZrBDSecFUYTogK+ckAlWY+vK2/QLd9mzHPeYuf4XMVHpBh+1at9p3+M9S52qwzWAUoPBhm0ZrJzRmwYLHB9X7xyR+faIyPnRCvo03crCLOi3p7sXUi15kp0NKQ95snf+uBVp5wAOANu4CJ4soXnmYO22OWLrFVf8ry0IvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x0IHAzpiQihiJrfRkZ8tj94fFA4Cx5TdLGbvb1cEtxg=;
 b=y2lwEskagsdosV9wg4M52OuOPPoeRzrXI1AIANeBwq5YKRAa6tNyRzJiCueDYfv1hZ32xz7yK12h11/jIzTBMvGavauwXcNRVCOGnk2ctWlZWSgazvm1FKl2Au6cfuqlkB6dn8SU7ENI2EQxcfwzLNA7FAWWrgPhqgTg4/eBMQ8=
Received: from DM4PR12MB5152.namprd12.prod.outlook.com (2603:10b6:5:393::16)
 by SN7PR12MB7788.namprd12.prod.outlook.com (2603:10b6:806:345::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 01:33:00 +0000
Received: from DM4PR12MB5152.namprd12.prod.outlook.com
 ([fe80::8874:ea43:ba4a:e73d]) by DM4PR12MB5152.namprd12.prod.outlook.com
 ([fe80::8874:ea43:ba4a:e73d%3]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 01:33:00 +0000
From: "Zhang, Jesse(Jie)" <Jesse.Zhang@amd.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Subject: RE: [PATCH] drm/amdkfd: Update the perfcount bit on existing GFX12
 queues
Thread-Topic: [PATCH] drm/amdkfd: Update the perfcount bit on existing GFX12
 queues
Thread-Index: AQHdiUs1bDbaI2ZcakaH2o6d5ktyWrdXhwKAgAXOIvA=
Date: Tue, 15 Dec 2026 01:33:00 +0000
Message-ID: <DM4PR12MB5152AFEE738C44EF8219EDE4E35F2@DM4PR12MB5152.namprd12.prod.outlook.com>
References: <20261211083949.126838-1-Jesse.Zhang@amd.com>
 <sashiko-outbox-262920@kernel.org>
In-Reply-To: <sashiko-outbox-262920@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-15T01:30:27.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR12MB5152:EE_|SN7PR12MB7788:EE_
x-ms-office365-filtering-correlation-id: e7cd4c10-71a7-4f0c-7984-08df5a4b5aff
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|4143699003|261009223027099003|38070700021|18002099003|22082099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info: R/rzfI/fzMubUPZH2seZFxFrNGoInqPJJyVEdPr9E2gNe7NMh4asl/i7OYjL/AWI6oAckpPhozus4G+AXI7xOH7zY/n1w1aXf8Zw0xNtiNy/8A+dAoQsf/jbjll7U6o7qSSfdQ/yfO5ydmn9orDkdlCLGAJ0tr/hN+6HMXfKeaghW3F8ou3skDuQXiPx2QKl++XxRVckLPpPVRp2hAo5wvf5uCVzfv+m5qr1NDm1Yhc3mwx/MDc5qg2z7wSmQcufMQ5YwxdWqgkYhZ/WJPoQ1muqSCSwP2Uyr2Tm7Cvcpf1yWOaLF5ujvbfLaZwe0P79UgzH8vSnJGJn9csJNGVjz3woFt/kFw+Mpx9+lks/IeJp2TBhPKZz4DKM+d6IxDEj298qP6N65i8sMqAnAUmFolQSU3ZwSNyjaQIQRnUEMQ9XCecEVRLjKQFt1aBt34Vp7qeKG7+6XZ+gT8D89orvwORZI723qg+bbZ3yhyIzya8sYRz7U/vVJVLT0h5jduUQ6g4vfH7Kn5iunSpM2hb7tWpsz6N4y94RaUzIm5aOuOdl35JD6gdzhknz3K8J4z+WdCT4HQZpxY0EL/xWY0lE+f0FfID6gIXXTHZDkwBoExN2IC6pMpUXwEhPoJerVExT8w/bXdzWErHwiQ4I72Wo/qtEfvkBxo1+qusz+tHndJU=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5152.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(4143699003)(261009223027099003)(38070700021)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?4ocNVfCf3F3k9q9fPEbtfrxn7ct7n3DPoqlfj4D9Y1CQIZhUVGT0sxot6q2M?=
 =?us-ascii?Q?L7T67pt0NcY1mCRcuTTuNVZDMG0xO70DzsCFlIi2eQAQFVZQBZbDCkmg6JbR?=
 =?us-ascii?Q?Pp+Aq6tELEeKLGD02SzMIFuxDw0LfWH9QjeIcjgpnMe51sAfIzvCZ659F452?=
 =?us-ascii?Q?8ZavB/nFWQ2R1PEJo1Z531jPvbm4WheDPZ+Xmut4Tc5VtJPSK33y5s8hkTej?=
 =?us-ascii?Q?GclvRNS+RCfESN+DrawMxImxcLX6O+Sxu4jTTPNafc0/s/hdMc6qRGPNf8UZ?=
 =?us-ascii?Q?yf+cIwztcYbXdnz1deKVyMhJ34lMTmU05PuQ5HGeF484vq8GcYNZMCJQouuh?=
 =?us-ascii?Q?qZzxhMgzkjYM6AcqZD5c8VtLZ3whjGH8gj5MM/hBnpGau88eBy8J5M8yxcp7?=
 =?us-ascii?Q?dAQrNOO8DrNTYtlN0qr/XNjXRkxPE6TrjUMHUUoTS3Egb4qxdvmgVaQhQVQb?=
 =?us-ascii?Q?vF99E0kWhMRjmQXEVOEv7k+UhIrfEodB6mlBEe2chUpJ0OO5LKnHw+B4EEDD?=
 =?us-ascii?Q?y1w3GQTtMaX9/jG27euZvWlTByVnxuKIRCPabeqAVKo7Q5P1O06r/GfrQ2SN?=
 =?us-ascii?Q?FM+je9pHK9CIegHQrFQUz6Mv/YuZ02o4QAdTXt56etFYwIYamPGcWSkE8XcO?=
 =?us-ascii?Q?cuRyNiJn09eUSkfXWFF46+x+DeDWfUlyrMryKm1GELyq+aLpgJ/DKdWdqS9K?=
 =?us-ascii?Q?nKggaljyZKCd3Hb79wo/7Y9bhMLbpW98/ic1GSlQZYeluuZ/AOn+Rf+DrN3G?=
 =?us-ascii?Q?gWpwP1OMuaZgHQbt4nvrQXJDGC+eUoj9QvkUqa7rrNputAAnvbaAvyDilK8Z?=
 =?us-ascii?Q?khZ2pxkfBNWrms2Cq0x+3apTqvokLOF+Ckb4ODSKNPYzIPQ6oVUxLWygLzh4?=
 =?us-ascii?Q?Xo9AngsiHDe7h/UaIFlz9/ZA8JaHkULjKUZk2ejFqpsvJUZAvxBjW9px88wu?=
 =?us-ascii?Q?G3DRXwINVExzReJDVQj9ZuYDjKmKKSFSgbApfqWUGYdUnu6WAM6NFLsJX88E?=
 =?us-ascii?Q?r5qFkIYQ4q5CFEck2s9QsgHY541VBqmIooQwFNCnCfGpwXT3TbUJGTbGrzDj?=
 =?us-ascii?Q?7If7kC5vt669R7VRCF8u77vTD4ZorOrToHTW5gzkHfKglYcAlj5GQGms07qe?=
 =?us-ascii?Q?yE2A79TiHXq5WdZun/2rln6sw6KOwwfOpDp2O0UudWlSiWxRTPhh8cO1+6sz?=
 =?us-ascii?Q?HcXQnIt623vapCdikU/LoCRkZdbc1pXf50zDsfAal8TsBO25Td0nk3tfOPBt?=
 =?us-ascii?Q?9nVkS8luRWwWGZFm5ngHf5zf9pdQF1ueNfFHPTnJGzpCTcRWE8hXdnDRCvhx?=
 =?us-ascii?Q?cQmXHUX8KZubeLOQnV78zeRdoh28edIsZTQS+yTJTaGKD1Z9h3EqhTz2/jKf?=
 =?us-ascii?Q?PCeswS1B//yDaQjDNTEENmYoUrnsIDq4N3jazaj2DIFPSroelL21kzid3dwO?=
 =?us-ascii?Q?umAcREoyoQj9zUrTS77beJ1irc2zKK3B4r1eE6H6nbDJnaD7Ng7TQ2RAfySw?=
 =?us-ascii?Q?7rHWU3DKQe/i2YeGbLMxJbddQaji5xyH3z8AErTYfX43z7CCot44xDPx1zqS?=
 =?us-ascii?Q?DzCDweDUPJrlSC7K/Gff2zVlVemTO9Wd2YBDTlBgVzp4xj9XG5CmzjzStX1T?=
 =?us-ascii?Q?lAdYtSP1N81YqyTn8Ekd2Upni3Ol9b5Av7uT7kzbpIQRKXYx8usBY1yQUDMt?=
 =?us-ascii?Q?jtkMJSctfayWjaJyW8z4JS3ouD2Gtddt7Lah8g7xutpH5SR9?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5152.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e7cd4c10-71a7-4f0c-7984-08df5a4b5aff
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 01:33:00.5356 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: dnyikXp2qiCYt6V/I+1L1XEbkISheXBILF2485/9/421czscvWOUt/k2o+xiF8aWDxYnP/FhErjJIx3l/74M8w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7788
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

> -----Original Message-----
> From: sashiko-bot@kernel.org <sashiko-bot@kernel.org>
> Sent: Friday, December 11, 2026 4:51 PM
> To: Zhang, Jesse(Jie) <Jesse.Zhang@amd.com>; amd-
> gfx@lists.freedesktop.org
> Subject: Re: [PATCH] drm/amdkfd: Update the perfcount bit on existing GFX=
12
> queues
>
> Thank you for your contribution! Sashiko AI review found 1 potential issu=
e to
> consider:
> - [High] drm/amdkfd: bitwise AND breaks perfcount disable in GFX12
>   update_mqd()
> --
>
> commit 680dd0d4e0a2dcf4d15e94fe41e3b57413cb7bae
> Author: Jesse Zhang <Jesse.Zhang@amd.com>
>
> drm/amdkfd: Update the perfcount bit on existing GFX12 queues
>
> This commit updates GFX12 update_mqd() to set or clear
> compute_perfcount_enable based on the perfcount flags in
> minfo->update_flag.
>
> > diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c
> > b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c
> > index 1d9b4890909f8..42587dacd48d9 100644
> > --- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c
> > +++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c
> > @@ -238,6 +238,13 @@ static void update_mqd(struct mqd_manager
> *mm, void *mqd,
> >     if (mm->dev->kfd->cwsr_enabled)
> >             m->cp_hqd_ctx_save_control =3D 0;
> >
> > +   if (minfo) {
> > +           if (minfo->update_flag &
> UPDATE_FLAG_PERFCOUNT_ENABLE)
> > +                   m->compute_perfcount_enable =3D 1;
> > +           else if (minfo->update_flag &
> UPDATE_FLAG_PERFCOUNT_DISABLE)
> > +                   m->compute_perfcount_enable =3D 0;
> > +   }
>
> [Severity: High]
> Does the bitwise AND on minfo->update_flag prevent
> compute_perfcount_enable from ever being cleared?
>
> In drivers/gpu/drm/amd/amdkfd/kfd_priv.h, the perfcount constants are not
> single-bit masks:
>
> drivers/gpu/drm/amd/amdkfd/kfd_priv.h:enum mqd_update_flag {
>       UPDATE_FLAG_DBG_WA_ENABLE =3D 1,
>       UPDATE_FLAG_DBG_WA_DISABLE =3D 2,
>       UPDATE_FLAG_IS_GWS =3D 4, /* quirk for gfx9 IP */
>       UPDATE_FLAG_PERFCOUNT_ENABLE =3D 5,
>       UPDATE_FLAG_PERFCOUNT_DISABLE =3D 6,
> };
This comment is based on old code; we have switched to using a bitmap to up=
date this flag on ASDN branch.

>
> Because UPDATE_FLAG_PERFCOUNT_ENABLE (5) and
> UPDATE_FLAG_PERFCOUNT_DISABLE (6) both have bit 2 set,
> set_perfcount(dqm, 0) matches the first branch (6 & 5 =3D=3D 4) and write=
s
> 1 instead of 0, leaving perfcount permanently enabled on existing queues.
>
> For the same reason, pqm_set_gws() passing UPDATE_FLAG_IS_GWS (4) also
> matches (4 & 5 =3D=3D 4) and spuriously enables perfcount.
>
> Comparing minfo->update_flag with =3D=3D (as the other MQD managers do) o=
r
> assigning disjoint power-of-two values in enum mqd_update_flag would
> avoid the collision.
>
> --
> Sashiko AI
> review * https://sashiko.dev/#/patchset/20261211083949.126838-1-
> Jesse.Zhang@amd.com?part=3D1
