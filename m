Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 262E9606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 02:56:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xfy1dNKe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B41E710E31C;
	Fri,  4 Dec 2026 02:56:44 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010067.outbound.protection.outlook.com
 [52.101.193.67])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA7D710E6CB
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 02:56:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BpRVI8bE4fTLFmCgHuUdWH9rv6SDt/OELC2XFEa7qFroFB2PkNzL+X4tIB28OrafpL0EGpCuaomZ+87TlE+QqVKkN2Nne+JpG4LuR/CCGJ6m0lLpOOLhrHNkViziAw9UDztPNB2QfmpWYIClU73X2j4S2/CkrGIhgd+39rfJGSE4M1oLo+CAbvYVFPhJ4BrLLtGucv5RC2UImXn5zbzyQRLAVWKDf2Mi+iWEKxfm80M/TrSvT3oSMTrchj/lM0iQ1fay6VHmB73zkItSGdc0wW7LXq2ypR+qrHunUsdVowfUXbol7DYZ2OgxgC/75vxZyeV75LPWnLyonNYDzFRNUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eJwrIrrXBjBdAKGDJkV3lbONkOfv8lCKoMw2o3bOgug=;
 b=vVLF/NOPCzv6XaEK/1n5/t9e5CHMQAxFXfk1efSCZ7JnG+waKJaBuRKkkQhNe/CdUtaxMXF5W09Iog0CwoMxp+n4/f/qjkHe7pcr/OaCKweg8mFHZMLnm/ioC24A2MvUHO+OU3IkMD5jGrQIEJUllD5+5MrlDF2borxgIGezSM6+n6p0eKpMWFo02zuVk1c7xhvZj1Os8B8+GFPzOmlQ73maesjeYteJivuk7vW8u8UPpdKmlnHT09wo/iElQJtvhf1SbWxxnRXt1d/mAa76Uw7s4bmTrkphaQxAWm/N2k6wzWN30x7yy/nNbZNT+llplwLrDZ/KEt0jy5BYs8gczg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eJwrIrrXBjBdAKGDJkV3lbONkOfv8lCKoMw2o3bOgug=;
 b=xfy1dNKe/vI81qfIUFwkjv9/UvoyipUOJg416cFNDHw4daPU9haTUkqfe8Qd2eLIUgyCb5bOEp6yRgDvPYcIHY+s5eWBzewDMKUiH1V7oTzksH+lQfz08gBDqKLS1JpSRXK68BW7xrN+lGADzB7lVBJvQzIPHRuU7Hsv94KVsSU=
Received: from CY5PR12MB6369.namprd12.prod.outlook.com (2603:10b6:930:21::10)
 by SN7PR12MB6888.namprd12.prod.outlook.com (2603:10b6:806:260::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 02:56:34 +0000
Received: from CY5PR12MB6369.namprd12.prod.outlook.com
 ([fe80::e019:4cd0:8259:f6b8]) by CY5PR12MB6369.namprd12.prod.outlook.com
 ([fe80::e019:4cd0:8259:f6b8%6]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 02:56:34 +0000
From: "Zhang, Yifan" <Yifan1.Zhang@amd.com>
To: "Yuan, Perry" <Perry.Yuan@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: "Deucher, Alexander" <Alexander.Deucher@amd.com>, "Koenig, Christian"
 <Christian.Koenig@amd.com>
Subject: RE: [PATCH 1/3] drm/amdgpu: keep PTL disable requests across GPU
 reset and resume
Thread-Topic: [PATCH 1/3] drm/amdgpu: keep PTL disable requests across GPU
 reset and resume
Thread-Index: AQHdgXJ5+bE4uvm4kE6Idw9A90kus7dMMy6w
Date: Fri, 4 Dec 2026 02:56:34 +0000
Message-ID: <CY5PR12MB636927DCBA06878337C0AF52C14A2@CY5PR12MB6369.namprd12.prod.outlook.com>
References: <20261201090028.86494-1-perry.yuan@amd.com>
In-Reply-To: <20261201090028.86494-1-perry.yuan@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Enabled=True;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SetDate=2026-12-04T02:56:27.0000000Z;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Name=AMD Public
 v26; MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_ContentBits=3;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CY5PR12MB6369:EE_|SN7PR12MB6888:EE_
x-ms-office365-filtering-correlation-id: dd42b0ea-9dcc-4cb3-adae-08df51b234fd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|261102123227099003|38070700021|261028144727099003|56012099006|261026121527099003|10067099003|261021121427099003|261021123027099003|261022105027099003|261026140227099003|261009223027099003|18002099003|22082099003|11063799006|5023799004;
x-microsoft-antispam-message-info: qhodVEVX+rLRQESGO2lQViAdXulA59ndE2+Hk1qSenETUf4PhHWQJHHtWtX9S2X2M8+ngqgJxj7cDduRD2aczAwJuuGlBbzDPyYge6S/CtaRcUFhbuJK+zu7nzxlrh0KAHUMckRRA4fm5exkWTZ2CT2MRhwgEzL//9gtonk7TEqR7dKbI3UmPeXI7/x2WKWRZkhsg3b0vR5tf7681AoUhtXkYpa/J8jwiAF7W3pXZNFyRh6YcvaZpXaGmVAhuP8NBYTqaiBXOGUO911wKNqzOdvFEbGWCgstiS8FKUsvlaYO7YtGeRWcGvbRCbatIS4ejeJdjZ74pzeDeoncTzU9ofPRj6NIR8yCIslijB02c2AKVlN/lsrqHvnteNRM1AOaRznmIjGUM127AlEXxwi0J7l1FfzKmNJlH/82V8iErwo+gYfJfhPyw6BjdNCmQ/J5xACahyNt/MPYpBsn0kB1PzHD7zC37Arh64mkUTn0hKpPgKy/UMq8nxDsbPyl+1cnFFwTOO/lMCq+nwqongY2IxwYwvB4x/SHpfT6r2jkkQflngEryHDUJMBpWXiKiq00MEYsx1gnTvvY+CYmH8tz7/6RXST+u1faFkr1tGurF54nEY3QL/NDlOu+RRKi/s7+MjiYksCEcMFpfKtgfbmEtvybt9QopyLqf9pAd/F1Q802VNA1Ax3m0ZWIZUx2wEO9QFHQk2h86pYUnoBPAPynPaASEa3hyBC2iNHwafqB3d4=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY5PR12MB6369.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(261102123227099003)(38070700021)(261028144727099003)(56012099006)(261026121527099003)(10067099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026140227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(5023799004);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?LQToNJvz73xPPcwKOlSCZL4W09zFjE+9NjWOBF7dzNY/cZOcsU/sp15jdHsW?=
 =?us-ascii?Q?Lik5SRk0pouXnWDzlLgWQJV+XKqrvg/DpL0PJCdNsIonf5Nhegwoy4Ru63kd?=
 =?us-ascii?Q?9qvpbySK5rMSap+HCDS4A+GBMzjJA5IQNhN78jX6YLWcge8VnA7o2chVumxG?=
 =?us-ascii?Q?LVXXvbEdmz3hvyjRi+ZTJpv6/PSnqznqqnwhHuhGqulmQ1lpkZcxQvvS8aUf?=
 =?us-ascii?Q?mL30Yd5CWEKvGeyt5hquhHKGVSioBX4w/xD5/7o29VUI1Oq4PtUfzOdyd0el?=
 =?us-ascii?Q?xYnYGp3KSQCvgFfXdTPCRW7Ce5uLvROcFFvL2rsFGWiNUzo9ophadD/nWb3x?=
 =?us-ascii?Q?UAaxAzFVmOzttRz9jAyylpnqEHfAiUaNkcXgghGe+lqi9kVJsDMyCZMTiFU8?=
 =?us-ascii?Q?Q0aZt0auc48HXnugkAH5ZzoR1wURAW5g9zM4nsYipNF2Qsna/Z1Bxhb3At7r?=
 =?us-ascii?Q?TniZInWmgVIQUH1AaA63sk+AmgfTplq7UJ6dx+kOGPcZjcxR+/D9TTWOMgxE?=
 =?us-ascii?Q?nKSAWMWSx0I1lWa5WdO80Lg84ziGIucBLea79NDjyjh57MBACnfqOp+ZvA9p?=
 =?us-ascii?Q?iK6Eu2hHr5orr19YuNmmJH7X/pEhG7lbrrElSO6DNAX2kWXgI+glrk97lNQB?=
 =?us-ascii?Q?vg5ZbKBAD9aH0EFlkU/H24zLoEAfUDQdG77rE1xgeBo5V0vAWalz9+pETl74?=
 =?us-ascii?Q?qTNXUKP4FVy+AOITt1qnZel5zrD6cV587/CBufQ6Rxg497000KTO0NlfkkAa?=
 =?us-ascii?Q?qsoQ8DevBbTVSmQEP/o/aiYWKQlUiRtGixiA3nebKhkChKBYCRgiFyi5uX6C?=
 =?us-ascii?Q?hR6q+GrHgmgmxCoQtnPEISLD2/5QYbizAdN9wCwrK14GYfDy9Ewj4FPnnhsf?=
 =?us-ascii?Q?P+34cS01s6ksHtJ8vLG7uT4BeL1w1x8aOPeH0HmABQZ9WKmupAjtxwgWnhId?=
 =?us-ascii?Q?E5t5r2Lf0I/HPUjsObUD96YSv30Mzin7pfUbk8AFbJbEvw+ObAZ9aQ6+GDfB?=
 =?us-ascii?Q?+cPqTjybo/z+RPENnoIE9Dw4n11puyS+noww21oEUSbjrPSSFdyl4tgzqlUI?=
 =?us-ascii?Q?rf6AzCl4UsUPoufZB5qg/gLyneacZfGHOQYZw0NPlxBEGCCxZU8JjFttgz3c?=
 =?us-ascii?Q?T1WJYoz3VzgVafJhjIzNFBfB9M6IDNG4/i8oAskiWV3Kcei23kzGYpYpKXv/?=
 =?us-ascii?Q?hIhrncf1rzeKe/LifElRnxaa6pIpj13N4pNYv1JjForMCeathYaSwgJ0dUyz?=
 =?us-ascii?Q?PZGkOY3mHCQwDkPxumzDqh6WvQiB7A4sYpRYR5OuOLohES2IlZCEgPI+lKPD?=
 =?us-ascii?Q?zcB8zX7eN8erKy3QGG5Kcw3PIvSNtiRoIZ+3IpyW8/2+zu7whXRkkyBSCPF9?=
 =?us-ascii?Q?gduWJ4FFFzhvysoWWXCbR/KLk37/cBiLmgBzUTSjLj6+Ifpubl5MIJ7s83T/?=
 =?us-ascii?Q?lZr2iaho4z1P+YpIp6EC12WrSH324JpEMuzPmOFSXPZX/Ykfpjug75d5zg1g?=
 =?us-ascii?Q?qO9ZUUr9mMbFvJc1PP8hkRtDoue7DjvCopwKMROi1NH3e98517lVNXLJ4qEI?=
 =?us-ascii?Q?SdM9QnTqVYG5zJ4wdzVW8xGdQJQfsm5GUYboEXnFcwwR2MHySzChJuiw6laA?=
 =?us-ascii?Q?jWD0Wg8+xTHbgkYxvR4tUTEflaTkc+QD5U9INI0TKQ2rNy9Ne3QtzxuGmG+Q?=
 =?us-ascii?Q?EQcYZwZvyenJLIGn/emM1k/vaSYr19aiwL5hhBBspCkXzrXv?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6369.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dd42b0ea-9dcc-4cb3-adae-08df51b234fd
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 02:56:34.4470 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: X0fA0hSQuwEJarR/UaXWn1kLBc4SCPR/bHNwUPahfr0Yq1PjfOCxI2+tUaXJut3F
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6888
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Public

This patch is :

 Reviewed-by: Yifan Zhang <yifan1.zhang@amd.com>

Best Regards,
Yifan

-----Original Message-----
From: Yuan, Perry <Perry.Yuan@amd.com>
Sent: Tuesday, December 1, 2026 5:00 PM
To: amd-gfx@lists.freedesktop.org
Cc: Deucher, Alexander <Alexander.Deucher@amd.com>; Koenig, Christian <Chri=
stian.Koenig@amd.com>; Zhang, Yifan <Yifan1.Zhang@amd.com>; Yuan, Perry <Pe=
rry.Yuan@amd.com>
Subject: [PATCH 1/3] drm/amdgpu: keep PTL disable requests across GPU reset=
 and resume

gfx_v9_4_3_perf_monitor_ptl_init() sets ptl->disable_ref to 0 every time it=
 runs. Besides the first init, that is late_init after a GPU reset and on r=
esume, and hw_fini on suspend. The KFD processes holding a PTL disable requ=
est survive all of these, and so do their
pdd->ptl_disable_req and the AMDGPU_PTL_DISABLE_PROFILER bit.

If a process holds the profiler lock across a GPU reset, its release afterw=
ards, by unlock, exit or kill, takes disable_ref from 0 to -1.
The 1 -> 0 transition that clears the PROFILER bit and enables PTL never ha=
ppens, neither for this process nor for later profilers, which move the cou=
nter between -1 and 0. A write to ptl_enable is blocked by the PROFILER bit=
. PTL stays disabled until amdgpu is reloaded.

disable_ref starts at 0 in the zeroed amdgpu_device and is balanced by the =
request/release pairs, so there is nothing to reset. Drop the reset so that=
 the counter keeps matching the requests that are held.

Fixes: dd61e27535a6 ("drm/amdkfd: Add PTL control IOCTL Option and unify re=
fcount logic")
Signed-off-by: Perry Yuan <perry.yuan@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v9_4_3.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v9_4_3.c b/drivers/gpu/drm/amd/=
amdgpu/gfx_v9_4_3.c
index e140430ce059..78ce980ac319 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v9_4_3.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v9_4_3.c
@@ -2463,7 +2463,11 @@ static int gfx_v9_4_3_perf_monitor_ptl_init(struct a=
mdgpu_device *adev, bool ena

        ptl->hw_supported_state =3D AMDGPU_PTL_HW_SUPPORTED;

-       atomic_set(&ptl->disable_ref, 0);
+       /*
+        * disable_ref counts the KFD processes holding a PTL disable reque=
st.
+        * They survive GPU reset and suspend/resume, so it must not be res=
et
+        * here.
+        */
        if (!enable && !amdgpu_in_reset(adev) && !adev->in_suspend) {
                dev_dbg(adev->dev,
                        "PTL disabled (amdgpu.ptl=3D%d)\
--
2.34.1

