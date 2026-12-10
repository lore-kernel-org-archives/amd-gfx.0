Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BB7606A330
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 18:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yexUBDY2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0BDB710ED93;
	Thu, 10 Dec 2026 18:13:41 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013027.outbound.protection.outlook.com
 [40.93.196.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5EE1D10ED79
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 18:13:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cyjyvFH8uswzWOGYAJtCAqchHSItvzc2JYGNXE4+PSFNrpn4zrTLTzZQHNCIItAg1LYCNDe4BzNigZnpbbgPTvyyNdNkzIv06tjJEXt2LSftV4yxWY3SZHf9clq6fjDtJVw81d8yH5jXMHb/dUpm7H/Synfzl1bSh9OqIr0eNFcy6yV97HUS2+Vh1oOPhZgrn9P+tYm017wrqIcnhX3ejdv+m7swGMhFRnLw4UHn856szXnME/HPSiobQoOQZ4Vq03g3QtOTqqawl6rf3LPIvOu3R/r0zrxg/JQg2TWejoMq8DJbGFZxN18vlU0dpEUqbT5mzObUQ0PS9TLEi4Aiew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p4TUoj/aQbKNpmPsVPZCwVml/Dsp7Sxf0B4PboMFnp8=;
 b=VENpRqbm7NrHy8QEHJZ1kwjGB7IkAXm7f4gZRn/L9B3qDN5jqOd+2FMvojj7XMQ1OoZs+2RTUvKjWOCLLpTQRy9C4QCc1gGS2/pg3WeJjTFNGEMsg/88DHIPZobordF7mPX+B88vjpQZP57pDrawjhyxgbdt7PPOh+aQXmkNTokjrtSAgy3/Nj01db66sAXtrarVz0RXgyF6rxJtEGsi8cha59WRM9myj+VaTCZnuL3MnEjp9FQDG8ahxetLKAu9C/TdY1NdvgxQNcZtJb2bCTceudwI0F9HwRx3I7QMEJYJe1qFf5SJHV+gtqHnLsnH+sKLQ5fu4GHBjYEpbmicaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p4TUoj/aQbKNpmPsVPZCwVml/Dsp7Sxf0B4PboMFnp8=;
 b=yexUBDY2IYTDGydM3ZS912CuMw8KTy7krP/+GASn1CUNbaDDxTYn6SHbprHa7F7/1deIxqiEBSXvXLHEESleuBoQgcPLy3al42U9Aj2llwIudynk+Q5p3xvGd+p8qTcm+CMbjyC4zthiR3y9EXjoXVpsuy4njqCBs0zhRLEjoCs=
Received: from PH7PR12MB6812.namprd12.prod.outlook.com (2603:10b6:510:1b6::15)
 by CH9PR12MB809658.namprd12.prod.outlook.com (2603:10b6:610:314::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 18:13:30 +0000
Received: from PH7PR12MB6812.namprd12.prod.outlook.com
 ([fe80::a6a8:1bde:c3fb:1069]) by PH7PR12MB6812.namprd12.prod.outlook.com
 ([fe80::a6a8:1bde:c3fb:1069%6]) with mapi id 15.21.0688.009; Thu, 10 Dec 2026
 18:13:29 +0000
From: "Deucher, Alexander" <Alexander.Deucher@amd.com>
To: "Min, Frank" <Frank.Min@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: "Min, Frank" <Frank.Min@amd.com>, "Zhang, Hawking" <Hawking.Zhang@amd.com>
Subject: RE: [PATCH 3/5] drm/amdgpu: update table info retrieval from
 discovery binary
Thread-Topic: [PATCH 3/5] drm/amdgpu: update table info retrieval from
 discovery binary
Thread-Index: AQHdhzFkiBeooPPVyU+S6oXfSxBE9bdWlaEQ
Date: Thu, 10 Dec 2026 18:13:29 +0000
Message-ID: <PH7PR12MB6812A7185602995E58846D6EF7542@PH7PR12MB6812.namprd12.prod.outlook.com>
References: <20261208162921.1228495-1-Frank.Min@amd.com>
 <20261208162921.1228495-3-Frank.Min@amd.com>
In-Reply-To: <20261208162921.1228495-3-Frank.Min@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-10T18:12:25.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH7PR12MB6812:EE_|CH9PR12MB809658:EE_
x-ms-office365-filtering-correlation-id: 6567581f-fd25-4eeb-1d94-08df56e94b28
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|10067099003|261026121527099003|261102123227099003|261021121427099003|261021123027099003|261009223027099003|38070700021|11063799006|4143699003|56012099006|22082099003|18002099003;
x-microsoft-antispam-message-info: nb84fgyweRJfc/2UOfE4cjgxJYKiKnhoPGRLVneWAgMF1/t1I5aRWgTUpxL+PK+8VRAUgk/D2J2NMnGZlU7CUlQa7bAYxrEFSmEA8bSIAYnvbhFT8mf2y0q9SXwCmbbjfY/oUs3RNe4f0NFZJsBeJnHPb/rK8wtsS0C8ZiO3fRDCGi38Af4Gs/2O37Gkh7/iZoyg1CmTZVN4nps/d0DwRFrxK9B6wdzekGxc2Xfky/NYU34dn6w+3zuLEdfxLpYLWvq0v0z2S9gfrgEfzBKhid1A/L5XdU4xPbT/+TRd2M4bR7StPnv+Oyb9t17pEHUGOQGIa/+c5PxMirFBm30/iKdYc0CLLf4mQ4OKmO3dHwUCj8R7spDl9xztz+9pYNjkBqTTYVgpXPqOPPK9WGDiA0uZK43J/A0uxEgOfs+h62fXAAe9JAxeH9qor18L3/PwxUVnHU10Io1MGw3grKx4IeSFrW5pdt38HKrHMS1E7Xc0eOHFeUqEB9+st5+3w9yjESxqXmNlLOY2m8QAxeypSiBRy7rFlemX5WFPRuVVgMA3CWS2mDAv1fg2CDDb93Urgu1CAhbfJJIp0e6mbYgahHpvNikDKA76PPPBNynM5kBCHRegO/vULUzce4ASQf5IEXm/twCinTammfDpsVHnVo4GUpinXigS/Hf8V7TU6PeeSlmPaXCI7Cuasvk5OXxdTHFsiA0gC0CQk+5Axrto9qqJfL+9OYQsf+p6nyTKC+Y=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6812.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(10067099003)(261026121527099003)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003)(38070700021)(11063799006)(4143699003)(56012099006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?eO68W6lFx7LI25wZ3OHnlnw1MAE0e/w/s5wwNkirMzZkQY6I03oW5vPLHJ3p?=
 =?us-ascii?Q?oopCQCqibiNxdwcZLBGO6w5sUR56m+nVCZX7jbAdIWNyEIwtF1TuBa2Xp+iW?=
 =?us-ascii?Q?dVNcyguplBSbh5KW8NxiHvcVft5Pq75KDlraqtRZzt6ZItpD6R/R49UY/qjS?=
 =?us-ascii?Q?J7pyBaLwC6Zsy0Jsjb821M90iJH7QkjCtMFQ2wNoO6XpyGdRuCFE1XS0d4iS?=
 =?us-ascii?Q?/qlTpeKD9tHoNYH8uXEHq5Uck4xTNpk8JWAmMIaOEWUe2fGWDX8vQF3cjMwI?=
 =?us-ascii?Q?GzBAQPaXbkLoI5GDIaHYDI7/rdC9SwnZ7dYAWf4E2hX9tZMbD2+JmhHAUIWt?=
 =?us-ascii?Q?yINNHMO58On1TDZx/+/+qXbR5By3zGrXMqSMZmhcQMAr3H/t7QNPRoiqL0iW?=
 =?us-ascii?Q?bP6GlvmlsgMgt9E6jpw9bnOWOsTH18AREBEoGv36Fa9Xy7bviZ5nyk6vZQiH?=
 =?us-ascii?Q?WqTIKo1epc9OOXVdPzUmahetjRYCCQU5CubnRQvHpmvx81VH3pU4A+QVU3nt?=
 =?us-ascii?Q?8XshKltI7RiR71ixZVlYucg2k+cEBbdc+qwEFB7vsmn6Xy6QY8AiFu2bSXzv?=
 =?us-ascii?Q?nK1wr52T8WAhIK74X7rFdO32qq8XTIifQXg2Yaq99vrE71/VAbFGvBLkn55n?=
 =?us-ascii?Q?wgfXl5kdFldLSDpq3DB1NzT5uKXd6vyQhqxlktYWWfdqkW3vPNfNCvF/ejjN?=
 =?us-ascii?Q?06dH+rqgUeobCysW/wet+uBiBiiOHk6HM6/s/lh2q6oe2U6AjvXtixX0wceP?=
 =?us-ascii?Q?WKqYmlXgdDdjIxwlBPh183YJ0HU4M6Q0bsEi9De9YzEbilCX81kAzVY1CKl/?=
 =?us-ascii?Q?nQ9O3NEG6PT9EDTbwLUydxFZyAoaEQ14gJZEK8GVM4ZaPhxvpvUQm33HKVA1?=
 =?us-ascii?Q?1K35iD/0xQV/tRV6iEsy+P9vdYisi+84d5b1PzOqEmk2i87/NvJyUUUwqbTs?=
 =?us-ascii?Q?NyE+aFHRs4mgKrmCAdSiugVk70zE+TWqdEMCAe2A8geyvm7qXDhjwwTbL1E3?=
 =?us-ascii?Q?cXbrWt+SmsnNbbOw8g9S4dxatCnG6k0g0hgyU2pfHt3aedHf42ofN44ydKeo?=
 =?us-ascii?Q?lo+e8EdLCAJ2WBcWg5UdqWKCwVnzQpeUyWtQUMxqE2p8WedPEcpdw/tqIcgC?=
 =?us-ascii?Q?yXX0ZwI5BMT5E+VG0w83hNuQRRjAX1Upp5i8Eg9nAHlASLFiBp6VdAZDNb6Y?=
 =?us-ascii?Q?Nr8SrzOfTqQaXHukiP5KciOPo5hNx3NXc9+4wU5tL3j/3zvUg5mehceug37o?=
 =?us-ascii?Q?Uqm5dnafz9xM7/xDCH6GIAhd/cy3wfpZmvWcl2MhVCZzFJa5ngEIQCYPmAXo?=
 =?us-ascii?Q?cIHXc1x/zXzrNGQog4qUG5k2bkkP2xfaUjwGnWqPbJIL4pNhPgtspFkBPAn5?=
 =?us-ascii?Q?Af6iN8S5D1meReBGiFxiwNI6QYsLN4NXP+67jkOkgq0TsPNMUGneWp2xjILi?=
 =?us-ascii?Q?kw/CJ7qP+wwHKNam8nR05noYLzerVlyGFlorfHdXjyBn/T/DjWyEZHsN+KE3?=
 =?us-ascii?Q?3EAeqh5ht6SN3Ahd9rItYBf9xnvzBzojrMTyQT5xhp1YdAMuCKN0wUr2/MO9?=
 =?us-ascii?Q?L4ZhlYU6v9Ce8VLM6U10tGYpU1p7nxtAaAwKvY+JyipwQBx4qQUMIwq9P4kX?=
 =?us-ascii?Q?B80P42a64jScIqgNlBhTo+l+TUNhYj4jJHr6lBHPnUW6GfXKgqm3uA8Qkj+8?=
 =?us-ascii?Q?I8eU+KJr4m96qfhtHKMTCUruFDjibzEj9/T3jCXUCPRALIK7?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6812.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6567581f-fd25-4eeb-1d94-08df56e94b28
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 18:13:29.7833 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ghgxJsziVMQkMBY1HUdNnPwHXncAfd3TeaZH2zq/Lp8Gldp97vaVc5qqUVjJcUam9+YJZmrqK65wnVcny9cADw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR12MB809658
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

> -----Original Message-----
> From: amd-gfx <amd-gfx-bounces@lists.freedesktop.org> On Behalf Of Frank
> Min
> Sent: Tuesday, December 8, 2026 11:29 AM
> To: amd-gfx@lists.freedesktop.org
> Cc: Min, Frank <Frank.Min@amd.com>; Zhang, Hawking
> <Hawking.Zhang@amd.com>
> Subject: [PATCH 3/5] drm/amdgpu: update table info retrieval from discove=
ry
> binary
>
> Update table info retrieval from discovery binary to align with discovery=
 table
> update.
>
> V2:
> Look up v2 discovery tables by table_id, as the v2 header only lists the =
tables it
> carries. v0/v1 keep the fixed index.

Please double check that this doesn't regress any previous families.  I thi=
nk I ran into a regression when I tested this patch a while ago.  If that i=
s verified, the patch is:
Acked-by: Alex Deucher <alexander.deucher@amd.com>


>
> Signed-off-by: Frank Min <Frank.Min@amd.com>
> Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c | 33 ++++++++++++++-----
>  1 file changed, 25 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> index 990d0d1f0199b..fa9c6b9149c8d 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> @@ -610,11 +610,21 @@ amdgpu_discovery_get_table_info_from_bin(uint8_t
> *discovery_bin,  {
>       struct binary_header *bhdr =3D (struct binary_header *)discovery_bi=
n;
>       struct binary_header_v2 *bhdrv2;
> +     uint16_t num_tables, i;
>
> -     switch (bhdr->version_major) {
> +     switch (le16_to_cpu(bhdr->version_major)) {
>       case 2:
>               bhdrv2 =3D (struct binary_header_v2 *)discovery_bin;
> -             return &bhdrv2->table_list[table_id];
> +             num_tables =3D le16_to_cpu(bhdrv2->num_tables);
> +             if (struct_size(bhdrv2, table_list, num_tables) >
> +                 le16_to_cpu(bhdrv2->binary_size))
> +                     return NULL;
> +
> +             for (i =3D 0; i < num_tables; i++)
> +                     if (le16_to_cpu(bhdrv2->table_list[i].table_id) =3D=
=3D
> table_id)
> +                             return &bhdrv2->table_list[i];
> +
> +             return NULL;
>       case 1:
>       case 0:
>               return &bhdr->table_list[table_id];
> @@ -633,8 +643,8 @@ static int amdgpu_discovery_get_table_info(struct
> amdgpu_device *adev,
>       *info =3D amdgpu_discovery_get_table_info_from_bin(adev-
> >discovery.bin,
>                                                        table_id);
>       if (!*info) {
> -             dev_err(adev->dev, "Invalid ip discovery table version %d\n=
",
> -                     bhdr->version_major);
> +             dev_dbg(adev->dev, "Not found table for header version %d
> table id %d\n",
> +                     le16_to_cpu(bhdr->version_major), table_id);
>               return -EINVAL;
>       }
>
> @@ -645,15 +655,22 @@ static int amdgpu_discovery_table_check(struct
> amdgpu_device *adev,
>                                       uint8_t *discovery_bin,
>                                       uint16_t table_id)
>  {
> -     int r, act_val, exp_val, table_size;
> +     int act_val, exp_val, table_size;
>       uint16_t offset, checksum;
>       struct table_info *info;
>       bool check_table =3D true;
>       char *table_name;
>
> -     r =3D amdgpu_discovery_get_table_info(adev, &info, table_id);
> -     if (r)
> -             return r;
> +     info =3D amdgpu_discovery_get_table_info_from_bin(discovery_bin,
> table_id);
> +     if (!info) {
> +             if (table_id !=3D IP_DISCOVERY)
> +                     return 0;
> +
> +             dev_err(adev->dev, "ip discovery data table not found, head=
er
> version %d\n",
> +                     le16_to_cpu(((struct binary_header *)discovery_bin)=
-
> >version_major));
> +             return -EINVAL;
> +     }
> +
>       offset =3D le16_to_cpu(info->offset);
>       checksum =3D le16_to_cpu(info->checksum);
>
> --
> 2.43.0

