Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2135606A327
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 20:01:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PYWTGxji
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 55B5510EA73;
	Sun, 13 Dec 2026 20:01:10 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010059.outbound.protection.outlook.com [52.101.201.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8898910E80C
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 20:01:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RNggJE1Ww+IgnjqS8aMgJKyShnRxIryEtdPBpu56Ax8A7gfyVHIQ3BL20cjm4iTWjpL7OZLfHJ1WoAY9I28ydxJK6102fo6mV7yITWJtP710bvPn/g/Z3e5Ypj7J4+CgvMNgkey/MW/u03ddK7GInmyXlSlvUwhT0tN5HLNkllwFMpC1CDoFAZhEKqUeIE2kBXFbEwKtE4S7/3HW23TcjqBKVj3bbsmN+8MKbxB0Gedh7wASTqcag1XDGCjKIRA4At2icNCKg8xrSOkJG4bJGDYGnzm2EiVnfiGCXG2DdQidvhh7qGQ4+xCYjBQ4zw+SysQ5x7xScGTqOongDYAaRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ag2MSbdnOaSN6Zd06cahb9U7Iw3R7s9nHaECrnvNH6g=;
 b=zMoWEZt380bPJtWUokHGSvAFS6VSDQyTg1IBsOs/o+I+S6qEjhvvEj6hyrTtzPTXbmCcDqinzWLBYXjQyEdkv2/4AkEyUjcUr7g7t+1lziGxhh7l6Wlxp2aiIlmL+yWNFf2d9zcqqvp585wWiBii7mbr0mIfrlAfdC86ac7vesy9tT3R4kwuWDEoKs0sdkAGM9+6zFThMHGUuyeyF+FLsp2ffZ4n+enDMVqnDQHOCc9GbahKkvY5M27lWHOqN2ktTM9jsRTI1dLd3bjFEgyZSO989faMVOxrdFmRvkKN0l3BuQB/g55wZXfWHC5APECnuzaot7Q69o0+xnMMHP1KuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ag2MSbdnOaSN6Zd06cahb9U7Iw3R7s9nHaECrnvNH6g=;
 b=PYWTGxjiRIudJV/GzGg5W4jzNO3cnegyKsxgZFAid6i5UEQiyYsGP4dSpQyFKN2UEXcXALtsdHcHjOkglHBboIaNDtoz8KXR8AdQ+Bt4s3E1VG9tWHAUH0TCfuQ2xHVUYVakiXr58H0DsuxkENTS+jcC6Q4Yt4syFDIyb1fQg5c=
Received: from MN0PR12MB5978.namprd12.prod.outlook.com (2603:10b6:208:37d::10)
 by BN7PPFFF39339DD.namprd12.prod.outlook.com
 (2603:10b6:40f:fc02::6eb) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 20:00:59 +0000
Received: from MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b]) by MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b%7]) with mapi id 15.21.0688.011; Sun, 13 Dec 2026
 20:00:59 +0000
From: "Dong, Ruijing" <Ruijing.Dong@amd.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Subject: RE: [PATCH v4 4/9] drm/amdgpu: add NVE common layer and firmware
 loading
Thread-Topic: [PATCH v4 4/9] drm/amdgpu: add NVE common layer and firmware
 loading
Thread-Index: AQHdiZ326wd0sywj7kW45mcJRw4gEbda+4EAgABdcOA=
Date: Sun, 13 Dec 2026 20:00:59 +0000
Message-ID: <MN0PR12MB5978C8A78338ED70B933195B95512@MN0PR12MB5978.namprd12.prod.outlook.com>
References: <20261211183129.3936196-1-ruijing.dong@amd.com>
 <20261211183129.3936196-5-ruijing.dong@amd.com>
 <sashiko-outbox-266826@kernel.org>
In-Reply-To: <sashiko-outbox-266826@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-13T19:13:51.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN0PR12MB5978:EE_|BN7PPFFF39339DD:EE_
x-ms-office365-filtering-correlation-id: 5e78a4d1-1163-49fb-5a85-08df5953cebd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|4143699003|261009223027099003|6133799003|38070700021|22082099003|18002099003|261102123227099003|261026130827099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261022113327099003|261022105027099003|261022075727099003|261021135927099003|261021130227099003|261021121427099003|261021133027099003|261022115727099003|261026135527099003|10067099003;
x-microsoft-antispam-message-info: CrFWu+DQzsqSn6RkQ3JLAFHZGV92e4qHlAx+YVRkeuKwV44nP/D2YsHXoYXE2rzBSVHWxGSG/jBu/FnnQNc8hLy2UmemP2ks3sEcz+s7KIKyHIiXtaMJFqZxUULQ6+qS6669ktlOXFeCTVEiRaJDfSRc7I0tHN+9HjEguTS4bIqmyKsQnYZ28N4H/xYywjEiBGGSY+a4mo/cYDOrqbigNjqHB2PlNnFdzKk57iL8luVB1V3UtHxGJGuF42IcL7ubDSXKeXcV91NudTuRRBDwrYBUtIRbBjCRZPJ19JrcdcqoESG1Xv02CsG0A3Czk9xBL9FYyn7PZVrVocRjYjgnTuw0F8VS20XzBGihAzUo/b3gg+4k+s6rVdW20DvA+3ScsIovIp7xvZCwE3lkeTOzDTsQgEitaakA1Hf93ngX68gRDUbrjG+oHmkW2yX8EDqtD8Pyb10US3Dz+x7Fzsr0exJSu7I8yNVwHY6pdIYmaPAswmRujIlu0ZEd7DYG0ZYpaVmuxZL+NDS2Kbn5y5Tx8itbRENfaGpebeSMDKtyvFXkpBqc6ehgCQZRNKFfDUSK/OMAJQmGM/ad7eILTGf4jdH8dhnwyYv835OiR1adSMYKYy3uaXo04cb4VPF6qwl8c4kUJUzr3NaU3J1tFDikRFVIHF4nuLTo302Mu4P60lM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN0PR12MB5978.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(4143699003)(261009223027099003)(6133799003)(38070700021)(22082099003)(18002099003)(261102123227099003)(261026130827099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021135927099003)(261021130227099003)(261021121427099003)(261021133027099003)(261022115727099003)(261026135527099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?OfcZUofgQ100/K9v78aYWJEs/8RzeCwrLFlgq6DySzx8YPmWLc5WolVL8To2?=
 =?us-ascii?Q?BKCmKUfK1RnG/Jo8hLIVkKZIB95Cdyvc9YvPggaT7B1dk0VeDDr36WjHkulU?=
 =?us-ascii?Q?y2nIGtX8rFkxXiz6hXTIOi7YIyPtMuhG9LChjz9/QDzZYwLr91XZ5p+01ML6?=
 =?us-ascii?Q?SaU3+4MCHOuUYRWyWZ8ncORG9uPDuZZ/xh59wMIba/aF6rWjIW09nPZVhbmo?=
 =?us-ascii?Q?LwsF9i3uXB35N6zaUE+3sLXjnHwc0mufCtaCeVJ89/xerxEw4qqLtg1abyzk?=
 =?us-ascii?Q?id46QAEfd5t/Nx2HRPhgOYQ1F3Wxis7XbHo3+LIJQ///wA4w0515M0360bKx?=
 =?us-ascii?Q?JQmt/9HMuO8W7vwATkqMKBPM3Jd2ETjEdWsUXAWz5bZYhWA07gwI1ilq+acR?=
 =?us-ascii?Q?h6tYZZBypkGQrfwJSZcqSuz8uHjDIbCwivDsLRNdwt+uLTM2M78jdpFFO8Dh?=
 =?us-ascii?Q?+ofcdIatfLvpZOZ4qA41aGOrWVAIA/KlBcEr+pF7ZVX3EfhKcyvbfmHys5i6?=
 =?us-ascii?Q?ZimGV1UKqPkaENOk7NDkkH4lNAEx5Ln+KY7HjhN2XYtIV9s4NwSeemgkI+Ex?=
 =?us-ascii?Q?wrk6rrQw9d9EB65cQ9GVoEN8RSe6b4UdgWdzz+dRGrKVFY+W37RZM3VI94kD?=
 =?us-ascii?Q?JZi0d8QOM9Rvv4g7eB9zU2EQXv9IGrljJI+rThcx2H1mlm3cOQKbjYpCPE5Q?=
 =?us-ascii?Q?OQSwM+E7qJ9jod7TefNlTcSLByXXZU4zse9u+YWjw64vWCK003IQeL9mo9z3?=
 =?us-ascii?Q?Oo3KmypFPrwI++pMeDNhaD8URQ0cw+4zbSSQPLypcznlrliMMZME2FP92Ni3?=
 =?us-ascii?Q?n6VqabEvO1ETQgRejrAwjtM6K1SBBXhoCRwMxCP5br8frr1tjFSAePDijm2e?=
 =?us-ascii?Q?XE/aWef75TS1vWfk9vaCuE8QxLeGBoQqIPxw5c1GUHMQy3sGTzaxNMAMDM3X?=
 =?us-ascii?Q?9eRqTU9gHuf4LT/j3homyE2qxHqlBFEPFkJVLtHXyygxaeAH7X+kfnGnjWXp?=
 =?us-ascii?Q?tZw2JI4Y1tJV8kIlQO+7lcUaWLZg/92kbl1joqvYZeGUCGEsgG2RoPEzccGd?=
 =?us-ascii?Q?HO0I2+05kDpImy26HJ4tF/dY+Lecm36mYvgWinUaW6TDNOV8W51Eduft9b0l?=
 =?us-ascii?Q?/BbpBZI+6/HISDBOa140qs1JoqGROPM5E8MMyIdzB5B8B63rp58eRrYKp1Xc?=
 =?us-ascii?Q?am9Bobu0Z5cZ0xNRwS63UmBsEly4yNq2xXojz3bdmQUaDGht9IyL0BvPboUi?=
 =?us-ascii?Q?JamJzPpPFmJDj5Q8T2b/0i6pKELBbMxSC+ChdHulmbX4lgzy5H8BHMw/KIdR?=
 =?us-ascii?Q?aob1kz2BHzO3PRMrQHR66r8T1pxtTAkSaxInG5V2GHb1L80sm8ChSzjJA/QJ?=
 =?us-ascii?Q?LHBmhOpXt4XsEAKGHPgBK8phJYbjRwRYIuixNGkuEO0h+eLCuRKMWjLWxDL/?=
 =?us-ascii?Q?RcyivHAp2+eoM4znOkUGgW8CArjQGoqsLNJr813Dv+ukBodnhifxRApkNuuE?=
 =?us-ascii?Q?XkqAF4q8BLHvmfbvQCA3kameGsFIUNdPHsncP6CXcaVhufftAMZf9ZmtDPf8?=
 =?us-ascii?Q?zx6hOxbAx6E51cNg3E0+XjLljlc4JYMN47riklTX7tyq4at0kMSvMq6tofZa?=
 =?us-ascii?Q?Yh9V1DAKzGsmioHhWw5/ZptofOeHBMLZMyH7uuZWfN8+j2YVu0OnA0iV2y4g?=
 =?us-ascii?Q?sdJDas1VCkFaVQmdjjqXRYfD2rkc5+I517I+m94Myi5S/brI?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN0PR12MB5978.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e78a4d1-1163-49fb-5a85-08df5953cebd
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 20:00:59.5541 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 5YzJwiOVWdw7YKYYT3rSzMg0ebYxyJHayaMdR0npACZefD4ejuHBtZ2HeECS747j
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPFFF39339DD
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

On Sun, 13 Dec 2026 13:39:26 +0000, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Medium] drm/amdgpu: missing NVE firmware header and payload bounds
>   checks

The NVE firmware is parsed like the other IP blocks:
amdgpu_ucode_validate() only checks size_bytes, VPE reads its larger
header the same way, and VCN uses the same default copy in
amdgpu_ucode_init_single_fw(). No change here.

> - [Medium] drm/amdgpu: missing NVE ucode mappings in
>   psp_v15_0_3_get_fw_type()

The PSP 15.0.3 mapping comes with the NVE 0.5.0 support, which follows
this series. This series adds the NVE firmware types to the common PSP
mapping.

> - [Medium] drm/amdgpu: order-6 kzalloc in amdgpu_xcp_mgr_init() from
>   AMDGPU_HW_IP_NUM

Correct, struct amdgpu_xcp_mgr grows from an order-5 to an order-6
allocation. It is allocated once per probe and only on GPUs with an XCP
manager, and it was already order 5 before this series.

> - [Medium] drm/amdgpu: amdgpu_debugfs_nve_fwlog_read() misses
>   reset_domain->sem

Will be fixed in v5: the read takes reset_domain->sem for read around
the fetch, so neither the HDP invalidate nor the log reads run during a
GPU reset. copy_to_user() stays outside it.

> - [Low] drm/amdgpu: raw host-endian reads of VRAM fwlog metadata

Same as the VCN log: amdgpu_debugfs_vcn_fwlog_read() reads its host-endian
header with plain loads from the same kind of BO, and the other structures
shared with the NVE firmware are host-endian too. These are aligned loads.

> --
>
> commit c22db156966270732d972bb348c8e2b66aca6e95
> Author: Ruijing Dong <ruijing.dong@amd.com>
>
> drm/amdgpu: add NVE common layer and firmware loading
>
> This commit adds the device-wide NVE state, common helper layer,
> single-bundle firmware loading, interrupt handling, debugfs firmware log
> readers, and UAPI hardware IP definitions for NVE.
>
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_nve.c
> > new file mode 100644
> > index 0000000000000..6e5f897525ab0
> > --- /dev/null
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c
>
> [ ... ]
>
> > +   fw_hdr =3D (const struct common_firmware_header *) adev->nve.fw->da=
ta;
> > +   version_major =3D le16_to_cpu(fw_hdr->header_version_major);
> > +
> > +   switch (version_major) {
> > +   case 1:
> > +           nve_hdr =3D (const struct nve_firmware_header_v1_0 *) adev-=
>nve.fw->data;
> > +
> > +           NVE_LOAD_SS_INFO(&adev->nve, nve_hdr, sss, NVE_SUB_SYSTEM__=
SSS);
> > +           NVE_LOAD_SS_INFO(&adev->nve, nve_hdr, dss, NVE_SUB_SYSTEM__=
DSS);
> > +           NVE_LOAD_SS_INFO(&adev->nve, nve_hdr, ess, NVE_SUB_SYSTEM__=
ESS);
> > +           NVE_LOAD_SS_INFO(&adev->nve, nve_hdr, vpp, NVE_SUB_SYSTEM__=
VPP);
>
> [Severity: Medium]
> Can this read past the end of adev->nve.fw->data when loading a truncated=
 or
> malformed NVE firmware image?
>
> amdgpu_ucode_validate() only checks fw->size =3D=3D le32_to_cpu(hdr->size=
_bytes)
> and enforces no minimum header size, so casting adev->nve.fw->data to str=
uct
> nve_firmware_header_v1_0 without checking adev->nve.fw->size >=3D
> sizeof(*nve_hdr) can read out of bounds on a short file.
>
> Similarly, amdgpu_nve_setup_ucode() registers hdr->ucode_size_bytes witho=
ut
> verifying that ucode_array_offset_bytes + ucode_size_bytes does not overf=
low
> and fits within adev->nve.fw->size, allowing amdgpu_ucode_init_single_fw(=
) to
> memcpy() past the firmware buffer into the GPU firmware BO.
>
> [ ... ]
>
> > +   /* Page is shared with FW; snapshot and validate before use. */
> > +   depth      =3D READ_ONCE(ctl->depth);
> > +   entry_size =3D READ_ONCE(ctl->entry_size);
> > +   count_off  =3D inst->offsets.subsys_log[type].count_buf_off_from_lo=
g_ctrl;
> > +   data_off   =3D inst->offsets.subsys_log[type].data_buf_off_from_log=
_ctrl;
> > +
> > +   if (!is_power_of_2(depth) || !is_power_of_2(entry_size))
> > +           return -EIO;
> > +
> > +   if (depth > AMDGPU_NVE_FW_LOG_DEPTH ||
> > +       entry_size > AMDGPU_NVE_FW_LOG_ENTRY_SIZE)
> > +           return -EIO;
> > +
> > +   max_total =3D min_t(size_t, len, (size_t)depth * entry_size);
> > +
> > +   counts  =3D (uint16_t *)((char *)ctl + count_off);
> > +   msg_buf =3D (void __force __iomem *)((char *)ctl + data_off);
> > +
> > +   write_idx =3D READ_ONCE(ctl->wptr);
> > +   /* Pair with FW writes to slot data + counts before it advances wpt=
r. */
> > +   dma_rmb();
> > +
> > +   read_idx =3D sub->rptr;
> > +   if (read_idx >=3D depth || write_idx >=3D depth)
> > +           return -EIO;
> > +   if (read_idx =3D=3D write_idx)
> > +           return 0;
> > +
> > +   while (read_idx !=3D write_idx) {
> > +           unsigned int n =3D READ_ONCE(counts[read_idx]);
> > +
> > +           if (n > entry_size)
> > +                   n =3D entry_size;
> > +           if (total + n > max_total)
> > +                   break;
> > +           memcpy_fromio(dst + total, msg_buf + (size_t)entry_size * r=
ead_idx, n);
>
> [Severity: Low]
> Should ctl->depth, ctl->entry_size, ctl->wptr, and counts[read_idx] be re=
ad
> with little-endian IOMEM accessors instead of raw host-endian READ_ONCE()=
?
>
> inst->context.vcpu_bo is allocated in AMDGPU_GEM_DOMAIN_VRAM |
> AMDGPU_GEM_DOMAIN_GTT and msg_buf in the same BO is copied with
> memcpy_fromio(), while struct amdgpu_nve_fw_log types these firmware-shar=
ed
> fields as uint32_t rather than __le32.  On big-endian hosts, raw READ_ONC=
E()
> either fails validation with -EIO or clamps byte-swapped counts to entry_=
size
> and returns stale trailing slot bytes; on strict-IOMEM architectures, raw=
 CPU
> dereferences of PCIe BAR memory also violate IOMEM accessor requirements.
>
> [ ... ]
>
> > +   PM_RUNTIME_ACQUIRE_IF_ENABLED_AUTOSUSPEND(inst->adev->dev, pm);
> > +   r =3D PM_RUNTIME_ACQUIRE_ERR(&pm);
> > +   if (r)
> > +           return r;
> > +
> > +   guard(mutex)(&sub->read_lock);
> > +
> > +   if (!drm_dev_enter(adev_to_drm(inst->adev), &idx))
> > +           return -ENODEV;
> > +   total =3D amdgpu_nve_fwlog_fetch(inst, fwlog_file->type, sub->bounc=
e,
> > +                                  min_t(size_t, size, AMDGPU_NVE_FW_LO=
G_SIZE));
> > +   drm_dev_exit(idx);
>
> [Severity: Medium]
> Can amdgpu_debugfs_nve_fwlog_read() read BAR0 VRAM concurrently with a fu=
ll
> GPU ASIC reset?
>
> drm_dev_enter() only guards against PCI removal, and inst->fw_log.lock is=
 not
> held during the ASIC reset window while sub->hdr remains non-NULL:
>
> CPU0                                CPU1
> amdgpu_debugfs_nve_fwlog_read()     amdgpu_device_gpu_recover()
>   drm_dev_enter()                     down_write(&reset_domain->sem)
>   amdgpu_nve_fwlog_fetch()            unmap_mapping_range()
>     mutex_lock(&fw_log.lock)          ... (ASIC reset in progress)
>     amdgpu_device_invalidate_hdp()
>     READ_ONCE(ctl->depth)  <-- BAR0 VRAM read during ASIC reset
>
> Issuing direct PCIe BAR0 VRAM reads during reset can cause uncompleted PC=
Ie
> transactions, AER errors, NMI panics, or system hangs, and on ASICs with
> .invalidate_hdp implemented, amdgpu_device_invalidate_hdp() would also tr=
ip
> lockdep_assert_held(&adev->reset_domain->sem) in
> amdgpu_device_skip_hw_access().
>
> Acquiring down_read_killable(&inst->adev->reset_domain->sem) (or
> down_read_trylock()) around amdgpu_nve_fwlog_fetch() outside copy_to_user=
()
> would serialize these accesses against GPU reset.
>
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_psp.c
> > index 2e97a69bb00e5..91d80f38ec1fd 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
> > @@ -3869,6 +3869,12 @@ int amdgpu_psp_get_fw_type(struct amdgpu_firmwar=
e_info *ucode,
> >     case AMDGPU_UCODE_ID_MP5:
> >             *type =3D GFX_FW_TYPE_MP5;
> >             break;
> > +   case AMDGPU_UCODE_ID_NVE:
> > +           *type =3D GFX_FW_TYPE_NVE_UCODE;
> > +           break;
> > +   case AMDGPU_UCODE_ID_NVE_POST_LOAD:
> > +           *type =3D GFX_FW_TYPE_NVE_POST_LOAD;
> > +           break;
> >     case AMDGPU_UCODE_ID_MAXIMUM:
> >     default:
> >             return -EINVAL;
>
> [Severity: Medium]
> Does psp_v15_0_3_get_fw_type() also need cases for AMDGPU_UCODE_ID_NVE an=
d
> AMDGPU_UCODE_ID_NVE_POST_LOAD?
>
> psp_get_fw_type() dispatches exclusively to psp->funcs->get_fw_type() whe=
n
> non-NULL without falling back to amdgpu_psp_get_fw_type().  psp_v15_0_3_f=
uncs
> installs psp_v15_0_3_get_fw_type(), whose switch ends at AMDGPU_UCODE_ID_=
MP5
> and returns -EINVAL for both NVE ucode IDs, breaking PSP hw_init and NVE
> initialization on any ASIC pairing MP0 15.0.3 with NVE.
>
> > diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_dr=
m.h
> > index 894fca0a79cc9..002d85db0258a 100644
> > --- a/include/uapi/drm/amdgpu_drm.h
> > +++ b/include/uapi/drm/amdgpu_drm.h
> > @@ -959,7 +959,15 @@ struct drm_amdgpu_gem_va {
> >  #define AMDGPU_HW_IP_VCN_ENC      7
> >  #define AMDGPU_HW_IP_VCN_JPEG     8
> >  #define AMDGPU_HW_IP_VPE          9
> > -#define AMDGPU_HW_IP_NUM          10
> > +#define AMDGPU_HW_IP_NVE          10
> > +#define AMDGPU_HW_IP_NVE_DEC      AMDGPU_HW_IP_NVE
> > +#define AMDGPU_HW_IP_NVE_JPEG     11
> > +#define AMDGPU_HW_IP_NVE_ENC      12
> > +#define AMDGPU_HW_IP_NVE_VPP      13
> > +#define AMDGPU_HW_IP_NVE_AES_0    14
> > +#define AMDGPU_HW_IP_NVE_AES_1    15
> > +#define AMDGPU_HW_IP_NVE_VPP_ML   16
> > +#define AMDGPU_HW_IP_NUM          17
> >
> >  #define AMDGPU_HW_IP_INSTANCE_MAX_COUNT 1
>
> [Severity: Medium]
> Does raising AMDGPU_HW_IP_NUM from 10 to 17 push amdgpu_xcp_mgr_init() in=
to
> an order-6 kzalloc?
>
> struct amdgpu_xcp_mgr embeds struct amdgpu_xcp xcp[MAX_XCP], and each
> amdgpu_xcp embeds struct amdgpu_sched
> gpu_sched[AMDGPU_HW_IP_NUM][AMDGPU_RING_PRIO_MAX].  Adding seven IP types
> grows struct amdgpu_xcp_mgr by 87,360 bytes, pushing it past 128 KiB to
> roughly 215 KiB (order-6, 256 KiB).
>
> amdgpu_xcp_mgr_init() allocates it with physically contiguous
> kzalloc_obj(*xcp_mgr) (paired with kfree() in amdgpu_device_fini_sw()), w=
hich
> can cause compaction stalls or -ENOMEM probe failures on fragmented syste=
ms.
> Switching it to kvzalloc_obj() and kvfree() would avoid the high-order
> contiguous allocation.
>
> --
> Sashiko AI review * https://sashiko.dev/#/patchset/20261211183129.3936196=
-1-ruijing.dong@amd.com?part=3D4

Thanks,
Ruijing
