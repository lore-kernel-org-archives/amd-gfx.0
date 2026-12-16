Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F9D6606A320
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 21:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rQHmdu1l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2578010EE4A;
	Wed, 16 Dec 2026 21:16:23 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012004.outbound.protection.outlook.com [40.107.209.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E32D110EE4A
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 21:16:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yTXNap3cy5ZoNe6D694uop8iWLG2MqiWLGS5sNdQ7fgZqn8JKvwh47qHzeeGMYCt71l6Q8Y/2s1nr25MXKe+HvnR4NBDV0TiCVMFFZcX4dkPmvS6Q1cj7qX6AnsU3AAUaHuwcalqN1LwwFUcAnhmYlQKHqUV5WLH+hm2glmv3DJcxPYP22GoG8VMmUkt2K549/wjBFl1jlG5hR/8t3COXeQ5DjrRXGOMZctaaLyluwH2jOX/bcQ4hKSrIMJSVCNuzL1+4pwSjrgljcTfBTK9UYi495L/JxmK6tuMvORQzn3J/7A7scy34HL3oRIR64GMCqSvablt/Sr790gHnvI+Eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R6AjQlCf7xBltjHoXwnrUkcqh37wAGfn5o0X9uWG128=;
 b=rlQB0CCnIahJv7CZFmNLU9HIcQae6TaeQlEhKaNzyADiPwo4V+tv7BxjKVy/qTu4dW/PlpFUlIjowSSfEQFU3RDJVwM/vfhl3QhBDrQYLf60c7CT66rpwQ4aCjjKG3nUC6OkHDbS3ewri17bEwYs/QCfEkTHQRlVPA7tyAQkkAtHKmHPEVB0eOSXkqtI06DA1AjfKlK4iYvtlDcXa+ZRBZV/VuB42JKcqo1Zu1DTd5OoOfqXaVOZODrWlJdP+UagM4nMws1aVuPbWD/8JckO/IpOMlcCJm3/08+77TS/I8zMyMewjFxEJE8jeNeCmpoebR9tenBjsciiSsleLmP2Uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R6AjQlCf7xBltjHoXwnrUkcqh37wAGfn5o0X9uWG128=;
 b=rQHmdu1l07aPKbRs2SXmUDw7r5TMwr7+gtGBH5vbT4RQGihH7IQ6sHNG578r248rn92TDfp4S97pTnddU61xY5yQHN7BbcwqRLM4mpYyEbjEWjGcwOgZ+iomh0pethCLMkVecXQpXc9MQLnYOCR9j4qRzQi2aC2Ne2WNjfKqP0Q=
Received: from SN7PR12MB8769.namprd12.prod.outlook.com (2603:10b6:806:34b::12)
 by DS0PR12MB7971.namprd12.prod.outlook.com (2603:10b6:8:14e::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 21:16:12 +0000
Received: from SN7PR12MB8769.namprd12.prod.outlook.com
 ([fe80::e094:b6a7:4598:8f1a]) by SN7PR12MB8769.namprd12.prod.outlook.com
 ([fe80::e094:b6a7:4598:8f1a%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 21:16:10 +0000
From: "Deucher, Alexander" <Alexander.Deucher@amd.com>
To: Xavier Payn <xavier.payn@gmail.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: Sashiko AI review <sashiko-bot@kernel.org>, Mario Kleiner
 <mario.kleiner.de@gmail.com>, Gilles Risch <gilles.risch@gmail.com>
Subject: RE: [PATCH v4] drm/radeon: fix garbled LVDS panel on iMac10,1
 (21.5-inch)
Thread-Topic: [PATCH v4] drm/radeon: fix garbled LVDS panel on iMac10,1
 (21.5-inch)
Thread-Index: AQHdjOHsmOT+Kw/WykW6fSi5cV7FXbdgKIlw
Date: Wed, 16 Dec 2026 21:16:09 +0000
Message-ID: <SN7PR12MB8769239559FFA1A29B981304F75E2@SN7PR12MB8769.namprd12.prod.outlook.com>
References: <sashiko-outbox-271498@kernel.org>
 <20261215221609.11130-1-xavier.payn@gmail.com>
In-Reply-To: <20261215221609.11130-1-xavier.payn@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Enabled=True;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SetDate=2026-12-16T21:05:23.0000000Z;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Name=AMD Public
 v26; MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_ContentBits=3;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SN7PR12MB8769:EE_|DS0PR12MB7971:EE_
x-ms-office365-filtering-correlation-id: 47dea8b7-f2e6-4b67-44b3-08df5bb9ce61
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|23010399003|1800799024|366016|18002099003|22082099003|38070700021|10067099003|261026130827099003|261022115727099003|261021133027099003|261022075727099003|261021121427099003|261102123227099003|261021130227099003|261026135527099003|261021135927099003|261026140227099003|261022113327099003|261022105027099003|261026121527099003|261021123027099003|261028144727099003|261009221227099003|6133799003|4143699003|56012099006|11063799006|5023799004|13003099007|261009223027099003;
x-microsoft-antispam-message-info: FQc3d5hcPe1JQC0AmC7mpC5uxJIws+bjYxjZn++uIFVuupmx1CpPZ0tDO1K7tOZ4b4TdxicfOI/XRKAcmf3VGnYJUXzCm+QeSh4xdKFP6AEnEVQ/euSGzmp5pkjWv0zKHA2ZCtjNhWNyIWpJmEsfUA86vaHGiAgy2seLYmLlW+i8W10WfeGh7oWrQ4imTbkcZ2hsOot8b8xjYMnDibfpeUcSSvhitSihXZvyFzA1bSeXtdVigkgRfRLGdW4BKgutQeE0kHZgAdbQa/DHEoj7JWkaHgKsx9+pXtrwgu3gOmb40BIptBI41Ab410B6nrfzvVXrmASWS+zMUB9E/QynhckwJFMoZBhuVGWhEn5WXapG5KH8mQ2soBK/uqYSZnDroiPWh+c8bTO/f+mWvYMX/npb56qVd1eo0sqdobp78j/YaTVo7pmkDIA9AWeQlx+jOHbNdKgUT8BxtzgaTpVEG/RKdAAnF+8rFgeQXL0hIsAEzJDyVGlWlTAuPjg0A4MTnYT1F25WJn3XWJmBah6Sn5u140IXi5ZTIn6TkQWmzvcVvmhF2Cl/z/HQDC5MnMMbeuP62Jx26+z7m+qZ2IosicVN6oDGt24Hzqm4ljtdxCdHCrw8OuC0myRQYfv9cHQ5rU94GU2CcpjtXN22W4B/kdn0rPgPmD2vXobzTllYW2g=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR12MB8769.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(18002099003)(22082099003)(38070700021)(10067099003)(261026130827099003)(261022115727099003)(261021133027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261021130227099003)(261026135527099003)(261021135927099003)(261026140227099003)(261022113327099003)(261022105027099003)(261026121527099003)(261021123027099003)(261028144727099003)(261009221227099003)(6133799003)(4143699003)(56012099006)(11063799006)(5023799004)(13003099007)(261009223027099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?vOsSqpROnpZI9QZ1VsAXuqvyZSxGOnhVXIPAA/cMlA7e5YEVedbZm0jU2kZH?=
 =?us-ascii?Q?7YdldDGti1tJhd/t4YpNYV/pnuiz5/1vpLLu6bqv83cNUu7ugwGfVixjvTWr?=
 =?us-ascii?Q?NyKW+UxuyPJklB7AW6vmUEZ2PDt+yapA9tJmbWg/F+EYiCgVKaxwnuTQEwu4?=
 =?us-ascii?Q?+iMPvoZ8F8ww7fXlcjM6GMjdqFb45OZ3WTU8sUQYzzZyHDUbR9NF18EpIqqu?=
 =?us-ascii?Q?DUpJpnaFVaOEXFETrURqP3ullxe/2cWaTYiKq+roWW5y4UKyj8REIv7j0nra?=
 =?us-ascii?Q?mPm4E8jiJEGLuq0H2uF0tvMIbVHM9IrQrH7+UYOsnpPFD+IKJdMtufu1/9qP?=
 =?us-ascii?Q?o+vUgagUHfXYbE9Ph+du623rSEOtskEr6aWQmVzL4Fb94f3q4UV+IjUU1oef?=
 =?us-ascii?Q?5Y3tv9E0yMIxpaK4wePR/kDaFGLce1x6jbP4VK1N+Y1Hn8KHWS6LwJj5uKAF?=
 =?us-ascii?Q?r736zSmK24FERDZ+2QZI5SQxOfIf4PhegTZJ4ssEepe9oB7QM5XXzwmlHs+3?=
 =?us-ascii?Q?XO5D3/1RfnvTlqvCCeWNHT/jB0ojbWlPs6LxWRKH+vZtMEP+Q1Oum/bTexXM?=
 =?us-ascii?Q?Dqlt/J/ch8e+cY4giO9kdV3Jw0oRgjpR3DVPFkMUwaUDdOze1XlsybJgRkxP?=
 =?us-ascii?Q?UG8QfDajHzfLa1lGh804EszQRJZAbnjct45Lkux7jnjSWg8/ebodqk9dPEiJ?=
 =?us-ascii?Q?MibBPOwV5+n3U5LTdOyu+oC6SdXA1lm5YZON2ewvX5DV7dNYms38Z9f9oeH9?=
 =?us-ascii?Q?Od477IrLUGjfXhda+veNSRn01doCSCE2bb2BpbnZkDNqQfIg2DcHTswTqkvG?=
 =?us-ascii?Q?2y4GCRzeduEZppwZoEzn5Z10mEi+6/N1s3ksGitXeFlB+vIM+yAmiQfBGbo8?=
 =?us-ascii?Q?XfdiHwfoootB55w0fbuSc3rg8WKw+SfZlH8t+KrlUrbiAs9gMPS/7Vs/KhsA?=
 =?us-ascii?Q?dpuJhzsKtgQ7FyiVHs3/51oQIKEAi063nKKIbMJnulRG1EsPiZ4v9hXaOsc5?=
 =?us-ascii?Q?TfZ8Aho+7s9BHqsAby9QDQxroX1X2LmzSS+qAtArhybSyHq648BQnaRKNAlu?=
 =?us-ascii?Q?m2uFgHji4jUVRnboeZVrddIK5ZKp+qj+bz1YHuLrzhA58t+qd7omORHdiFAB?=
 =?us-ascii?Q?hHp6KYZUJlrRC0zUgOWFooY8OOrj4erzPnGdHMWbh3npPgvOWAXQJ4LabKR8?=
 =?us-ascii?Q?f2pShA+LiR2N3eKNw9GvS1EEOJJIfc1EpAzMNgT4p6o7T2aVON1rRclxLS4P?=
 =?us-ascii?Q?0rB2HHDty4yYcFOT67nkzKilTmWZr9BifYGniY53Dm//2H/pyf4Di423tPGa?=
 =?us-ascii?Q?DWN630qrTPS9vPYqp2TOA8hvrTPQ5qwDppxOy0x9maJaSliQNtFN7KOL+e/l?=
 =?us-ascii?Q?Wi3ygtLLc66YIcUJ6INktwX62GvQFtplwOLrAPBXESXNICP6i8/+s83EenTR?=
 =?us-ascii?Q?2prVEOcd6+K0J91SmH7cZyoPZYmBlDJh3aXzWRf+Peg3qdBLYzTw/Z4qmuqd?=
 =?us-ascii?Q?e5M3LX7dSR64ur74QfQ1D72evmg9v5nePzhU7Chht2RvoU5tINgLLyuwm/Sg?=
 =?us-ascii?Q?GzVOTaijr7+Cs+QsjRfdwauYfVIaGJ7FfGqzGx10w+DOWijKHOfOCmvWfdBJ?=
 =?us-ascii?Q?PyLmhwzC/nUigQ8TO2/t9h3/eeqWA3XvGxMuAGJ/MTZIuFCXVCA1UZiceh3G?=
 =?us-ascii?Q?FiGCAsMVhDx5OAkENGYIMowXzIogfuK7RRQkIUszATXlHbu9?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB8769.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 47dea8b7-f2e6-4b67-44b3-08df5bb9ce61
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 21:16:09.9088 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: A3tnnQ+UZr8Fp6v5yUEuAGj8vdOzjRjY9Il/XFKaqy3HiCwrQkPmZA6T+DmNx0MWdBk348vemmqVRTquRkjQgw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7971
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Public

> -----Original Message-----
> From: Xavier Payn <xavier.payn@gmail.com>
> Sent: Tuesday, December 15, 2026 5:16 PM
> To: amd-gfx@lists.freedesktop.org
> Cc: Xavier Payn <xavier.payn@gmail.com>; Sashiko AI review <sashiko-
> bot@kernel.org>; Deucher, Alexander <Alexander.Deucher@amd.com>; Mario
> Kleiner <mario.kleiner.de@gmail.com>; Gilles Risch <gilles.risch@gmail.co=
m>
> Subject: [PATCH v4] drm/radeon: fix garbled LVDS panel on iMac10,1 (21.5-=
inch)
>
> The 21.5-inch Apple iMac10,1 (A1311, Mac-F2268CC8) uses a Mobility Radeon
> HD 4670 (RV730, DCE3.2, subsystem 106b:00b6) with a 1920x1080 dual-link
> LVDS panel on UNIPHY2 link B.  The panel's ATOM LCD_Info table (format 1,
> content revision 2) carries only a 1400x1050 @ 108 MHz placeholder timing
> and does not set the LCDPANEL_CAP_READ_EDID capability, while the panel's
> real EDID (read correctly over the LVDS DDC bus) specifies a 138.5 MHz du=
al-
> link mode.
>
> The mode actually programmed on the CRTC comes from the EDID
> (1920x1080 @ 138.5 MHz), but the LCD_Info table feeds the LVDS
> encoder/transmitter setup through radeon_atombios_get_lvds_info(), so the
> transmitter is programmed with the table's 108 MHz placeholder while the
> CRTC streams a 138.5 MHz dual-link mode.  The internal panel displays a
> garbled, tiled image as soon as KMS takes over, and nomodeset is the only
> workaround.  The bug was reported in 2015 and never resolved:
>
>   https://bugs.freedesktop.org/show_bug.cgi?id=3D88799 (now drm/amd#580)
>
> Fix it by correcting the driver's in-RAM copy of the LCD_Info table
> (10800 -> 13850 in 10 kHz units, plus the RGB888 and FPDI bits matching t=
he
> panel's 8 bpc digital sink and FPDI framing) at the end of
> radeon_atombios_get_lvds_info(), after lvds->native_mode has been built f=
rom
> the table and before any ATOM command table consumes it.  The table pixel
> clock is what the LVDS transmitter setup consumes, so this brings the
> transmitter and the CRTC back in sync.  The change is guarded by PCI iden=
tity
> (device 1002:9488 with subsystem 106b:00b6) plus the exact table
> format/content revisions and the 108 MHz placeholder pixel clock, so no o=
ther
> board is affected; the ROM itself is never flashed.
>
> To make the in-RAM table write safe, record the allocated length of the B=
IOS
> copy in a new radeon_device::bios_size field, set it at every site that a=
llocates
> rdev->bios and cleared wherever it is freed or reset; the fixup validates=
 the
> LVDS_Info table offset and size against it before writing
> (atom_parse_data_header() itself performs no bounds checking).  The write=
 is
> serialized against ATOMBIOS command table execution (which reads ctx->bio=
s
> under ctx->mutex from
> atom_execute_table_locked()) by taking that same mutex.
>
> While touching the BIOS paths, fix two pre-existing rdev->bios inconsiste=
ncies
> the new invariant made visible: radeon_atrm_get_bios() now records only t=
he
> number of bytes actually fetched rather than the full allocation and clea=
rs the
> pointer/size when the signature check rejects the image, and
> radeon_read_platform_bios()'s local free_bios label now clears the pointe=
r and
> size after kfree() instead of leaving a dangling pointer behind.

Please split that into a separate patch.  The two are separate changes.

>
> This is the same class of Apple panel quirk as commit 564d8a2cf3ab
> ("drm/radeon: Fix eDP for single-display iMac10,1 (v2)", dark eDP panel o=
n the
> 27-inch model) and the 2026 iMac11,1 fix, but a distinct defect:
> here the panel garbles instead of going dark.
>
> With this patch the internal panel works at its native 1920x1080 mode und=
er
> KMS, brightness control appears via radeon's DIG backlight
> (/sys/class/backlight/radeon_bl1), and suspend/resume restores the pictur=
e and
> backlight (with the mainline LVTMA_PWRSEQ restore in place).
>
> The fix originated in the out-of-tree OmaBoot project (omarchy-vintage-in=
tel-
> imac-fix, patches/panel-encoder-combined.patch,
> GPL-2.0); this patch adapts it with a widened guard that accepts both kno=
wn
> VBIOS revisions of the LCD_Info table (ucLVDS_Misc 0x4d on the OmaBoot te=
st
> unit, 0x03 on the submitter's unit).  The adaptation and hardware testing=
 were
> carried out with the assistance of an AI coding agent under the direction=
 of the
> submitter.
>
> v2: serialize the table write with atom_context->mutex; add the
>     radeon_device::bios_size bounds check; fix guard description and
>     commit-message accuracy (Sashiko review).
> v3: move the fixup to radeon_atombios_get_lvds_info() (Alex Deucher);
>     the EDID cross-check from v1/v2 is dropped since the EDID is not
>     available there, the guard remains board-specific via PCI identity
>     and table fingerprint.  Regenerated against mainline (the posted
>     v1/v2 were generated against the Ubuntu 6.8 source where the
>     testing was done; the 6.8 driver code for this path is functionally
>     identical).
> v4: ATRM now reports only the bytes actually fetched and clears
>     pointer/size when the image is rejected; the platform-BIOS
>     free_bios path clears pointer/size too (Sashiko review of v3);
>     removed the stale connector-probing rationale from the mutex
>     paragraph.
>
> Link: https://bugs.freedesktop.org/show_bug.cgi?id=3D88799
> Link: https://gitlab.freedesktop.org/drm/amd/-/issues/580
> Link: https://lists.freedesktop.org/archives/amd-gfx/2026-
> December/160289.html
> Link: https://lists.freedesktop.org/archives/amd-gfx/2026-
> December/160379.html
> Link: https://lists.freedesktop.org/archives/amd-gfx/2026-
> December/160716.html
> Reported-by: Sashiko AI review <sashiko-bot@kernel.org>
> Signed-off-by: Xavier Payn <xavier.payn@gmail.com>
> Cc: Alex Deucher <alexander.deucher@amd.com>
> Cc: Mario Kleiner <mario.kleiner.de@gmail.com>
> Cc: Gilles Risch <gilles.risch@gmail.com>
> Cc: amd-gfx@lists.freedesktop.org
> ---
>  drivers/gpu/drm/radeon/cik.c             |  1 +
>  drivers/gpu/drm/radeon/evergreen.c       |  1 +
>  drivers/gpu/drm/radeon/ni.c              |  1 +
>  drivers/gpu/drm/radeon/r100.c            |  1 +
>  drivers/gpu/drm/radeon/r300.c            |  1 +
>  drivers/gpu/drm/radeon/r420.c            |  1 +
>  drivers/gpu/drm/radeon/r600.c            |  1 +
>  drivers/gpu/drm/radeon/radeon.h          |  1 +
>  drivers/gpu/drm/radeon/radeon_atombios.c | 49 ++++++++++++++++++++++++
>  drivers/gpu/drm/radeon/radeon_bios.c     | 17 +++++++-
>  drivers/gpu/drm/radeon/rs400.c           |  1 +
>  drivers/gpu/drm/radeon/rs600.c           |  1 +
>  drivers/gpu/drm/radeon/rs690.c           |  1 +
>  drivers/gpu/drm/radeon/rv515.c           |  1 +
>  drivers/gpu/drm/radeon/rv770.c           |  1 +
>  drivers/gpu/drm/radeon/si.c              |  1 +
>  16 files changed, 79 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/radeon/cik.c b/drivers/gpu/drm/radeon/cik.c =
index
> a136354..f5d799e 100644
> --- a/drivers/gpu/drm/radeon/cik.c
> +++ b/drivers/gpu/drm/radeon/cik.c
> @@ -8736,6 +8736,7 @@ void cik_fini(struct radeon_device *rdev)
>       radeon_atombios_fini(rdev);
>       kfree(rdev->bios);
>       rdev->bios =3D NULL;
> +     rdev->bios_size =3D 0;
>  }
>
>  void dce8_program_fmt(struct drm_encoder *encoder) diff --git
> a/drivers/gpu/drm/radeon/evergreen.c b/drivers/gpu/drm/radeon/evergreen.c
> index 3cbc6ee..320a978 100644
> --- a/drivers/gpu/drm/radeon/evergreen.c
> +++ b/drivers/gpu/drm/radeon/evergreen.c
> @@ -5329,6 +5329,7 @@ void evergreen_fini(struct radeon_device *rdev)
>       radeon_atombios_fini(rdev);
>       kfree(rdev->bios);
>       rdev->bios =3D NULL;
> +     rdev->bios_size =3D 0;
>  }
>
>  void evergreen_pcie_gen2_enable(struct radeon_device *rdev) diff --git
> a/drivers/gpu/drm/radeon/ni.c b/drivers/gpu/drm/radeon/ni.c index
> 3890911..7bb9763 100644
> --- a/drivers/gpu/drm/radeon/ni.c
> +++ b/drivers/gpu/drm/radeon/ni.c
> @@ -2470,6 +2470,7 @@ void cayman_fini(struct radeon_device *rdev)
>       radeon_atombios_fini(rdev);
>       kfree(rdev->bios);
>       rdev->bios =3D NULL;
> +     rdev->bios_size =3D 0;
>  }
>
>  /*
> diff --git a/drivers/gpu/drm/radeon/r100.c b/drivers/gpu/drm/radeon/r100.=
c
> index 533215d..f360d45 100644
> --- a/drivers/gpu/drm/radeon/r100.c
> +++ b/drivers/gpu/drm/radeon/r100.c
> @@ -4014,6 +4014,7 @@ void r100_fini(struct radeon_device *rdev)
>       radeon_atombios_fini(rdev);
>       kfree(rdev->bios);
>       rdev->bios =3D NULL;
> +     rdev->bios_size =3D 0;
>  }
>
>  /*
> diff --git a/drivers/gpu/drm/radeon/r300.c b/drivers/gpu/drm/radeon/r300.=
c
> index 60a7847..472810f 100644
> --- a/drivers/gpu/drm/radeon/r300.c
> +++ b/drivers/gpu/drm/radeon/r300.c
> @@ -1498,6 +1498,7 @@ void r300_fini(struct radeon_device *rdev)
>       radeon_atombios_fini(rdev);
>       kfree(rdev->bios);
>       rdev->bios =3D NULL;
> +     rdev->bios_size =3D 0;
>  }
>
>  int r300_init(struct radeon_device *rdev) diff --git
> a/drivers/gpu/drm/radeon/r420.c b/drivers/gpu/drm/radeon/r420.c index
> 9a31cde..a497947 100644
> --- a/drivers/gpu/drm/radeon/r420.c
> +++ b/drivers/gpu/drm/radeon/r420.c
> @@ -373,6 +373,7 @@ void r420_fini(struct radeon_device *rdev)
>       }
>       kfree(rdev->bios);
>       rdev->bios =3D NULL;
> +     rdev->bios_size =3D 0;
>  }
>
>  int r420_init(struct radeon_device *rdev) diff --git
> a/drivers/gpu/drm/radeon/r600.c b/drivers/gpu/drm/radeon/r600.c index
> 8b62f7f..9023843 100644
> --- a/drivers/gpu/drm/radeon/r600.c
> +++ b/drivers/gpu/drm/radeon/r600.c
> @@ -3357,6 +3357,7 @@ void r600_fini(struct radeon_device *rdev)
>       radeon_atombios_fini(rdev);
>       kfree(rdev->bios);
>       rdev->bios =3D NULL;
> +     rdev->bios_size =3D 0;
>  }
>
>
> diff --git a/drivers/gpu/drm/radeon/radeon.h
> b/drivers/gpu/drm/radeon/radeon.h index 527b9d1..95e5eed 100644
> --- a/drivers/gpu/drm/radeon/radeon.h
> +++ b/drivers/gpu/drm/radeon/radeon.h
> @@ -2314,6 +2314,7 @@ struct radeon_device {
>       int                             disp_priority;
>       /* BIOS */
>       uint8_t                         *bios;
> +     size_t                          bios_size;      /* allocated length=
 of
> bios copy */
>       bool                            is_atom_bios;
>       uint16_t                        bios_header_start;
>       struct radeon_bo                *stolen_vga_memory;
> diff --git a/drivers/gpu/drm/radeon/radeon_atombios.c
> b/drivers/gpu/drm/radeon/radeon_atombios.c
> index c4e1272..92e339f 100644
> --- a/drivers/gpu/drm/radeon/radeon_atombios.c
> +++ b/drivers/gpu/drm/radeon/radeon_atombios.c
> @@ -1766,6 +1766,55 @@ struct radeon_encoder_atom_dig
> *radeon_atombios_get_lvds_info(struct
>                       }
>               }
>       }
> +
> +     /*
> +      * iMac10,1 (21.5-inch, Late 2009): the ATOM LVDS panel table carri=
es
> +      * a 108 MHz placeholder clock while the panel EDID requires 138.5
> +      * MHz over dual-link LVDS.  Keeping the table clock at 108 MHz mak=
es
> +      * the transmitter/DIG setup disagree with the programmed CRTC
> timing
> +      * and the internal panel shows a garbled tiled image (freedesktop
> +      * bug 88799).  Correct the driver's in-RAM copy of LCD_Info only;
> +      * the ROM is never flashed.  This runs after lvds->native_mode has
> +      * been built from the table, so only the raw table that later ATOM
> +      * command tables consume is changed.  The guard is based solely on
> +      * PCI identity and table contents; both known VBIOS revisions of
> +      * the table are accepted (ucLVDS_Misc 0x4d and 0x03).  The table
> +      * offset is validated against the allocated length of the in-RAM
> +      * BIOS copy (rdev->bios_size) before any write, and the writes are
> +      * serialized against ATOMBIOS command table execution (which reads
> +      * ctx->bios under ctx->mutex from atom_execute_table_locked()) by
> +      * taking that same mutex.
> +      */
> +     {
> +             struct atom_context *ctx =3D mode_info->atom_context;
> +             uint16_t size;
> +
> +             if (rdev->pdev->device =3D=3D 0x9488 &&
> +                 rdev->pdev->subsystem_vendor =3D=3D 0x106b &&
> +                 rdev->pdev->subsystem_device =3D=3D 0x00b6 &&
> +                 atom_parse_data_header(ctx, index, &size, &frev, &crev,
> +                                        &data_offset) &&
> +                 frev =3D=3D 1 && crev =3D=3D 2 &&
> +                 size >=3D sizeof(struct _ATOM_LVDS_INFO_V12) &&
> +                 data_offset + size <=3D rdev->bios_size) {
> +                     ATOM_LVDS_INFO_V12 *lcd =3D
> +                             (ATOM_LVDS_INFO_V12 *)(rdev->bios +
> data_offset);
> +
> +                     mutex_lock(&ctx->mutex);
> +                     if (le16_to_cpu(lcd->sLCDTiming.usPixClk) =3D=3D 10=
800
> &&
> +                         (lcd->ucLVDS_Misc =3D=3D 0x03 || lcd->ucLVDS_Mi=
sc =3D=3D
> 0x4d)) {
> +                             lcd->sLCDTiming.usPixClk =3D
> cpu_to_le16(13850);
> +                             /* RGB888 and FPDI; preserve dual-link and
> +                              * dithering bits (spread spectrum is
> +                              * tracked separately in ucSS_Id and is not
> +                              * touched).
> +                              */
> +                             lcd->ucLVDS_Misc |=3D 0x12;
> +                             DRM_INFO("iMac10,1 LVDS: ATOM panel clock
> 108000 -> 138500 kHz (RGB888/FPDI)\n");
> +                     }
> +                     mutex_unlock(&ctx->mutex);

This code can be simplified a lot.  The lvds_info struct is a union you can=
 you access the V12 struct via lvds_info->info_12.  Also rather than modify=
ing the driver's copy of the vbios, just update the encoder stucture's copy=
 of the relevant data.  E.g., lvds->lcd_misc.  Are you seeing that one of t=
he command tables is actually using ucLVDS_Misc directly?  I think the driv=
er sets those bits as inputs to the EncoderControl tables so just updating =
the driver's copy of should be enough.

Alex


> +             }
> +     }
>       return lvds;
>  }
>
> diff --git a/drivers/gpu/drm/radeon/radeon_bios.c
> b/drivers/gpu/drm/radeon/radeon_bios.c
> index 8692405..71777b3 100644
> --- a/drivers/gpu/drm/radeon/radeon_bios.c
> +++ b/drivers/gpu/drm/radeon/radeon_bios.c
> @@ -58,6 +58,7 @@ static bool igp_read_bios_from_vram(struct
> radeon_device *rdev)
>                       return false;
>
>       rdev->bios =3D NULL;
> +     rdev->bios_size =3D 0;
>       vram_base =3D pci_resource_start(rdev->pdev, 0);
>       bios =3D ioremap(vram_base, size);
>       if (!bios) {
> @@ -78,6 +79,7 @@ static bool igp_read_bios_from_vram(struct
> radeon_device *rdev)
>       }
>       memcpy_fromio(rdev->bios, bios, size);
>       iounmap(bios);
> +     rdev->bios_size =3D size;
>       return true;
>  }
>
> @@ -87,6 +89,7 @@ static bool radeon_read_bios(struct radeon_device *rdev=
)
>       size_t size;
>
>       rdev->bios =3D NULL;
> +     rdev->bios_size =3D 0;
>       /* XXX: some cards may return 0 for rom size? ddx has a workaround =
*/
>       bios =3D pci_map_rom(rdev->pdev, &size);
>       if (!bios) {
> @@ -107,6 +110,7 @@ static bool radeon_read_bios(struct radeon_device
> *rdev)
>       }
>       memcpy_fromio(rdev->bios, bios, size);
>       pci_unmap_rom(rdev->pdev, bios);
> +     rdev->bios_size =3D size;
>       return true;
>  }
>
> @@ -117,6 +121,7 @@ static bool radeon_read_platform_bios(struct
> radeon_device *rdev)
>       void __iomem *bios;
>
>       rdev->bios =3D NULL;
> +     rdev->bios_size =3D 0;
>
>       if (!rom || romlen =3D=3D 0)
>               return false;
> @@ -124,6 +129,7 @@ static bool radeon_read_platform_bios(struct
> radeon_device *rdev)
>       rdev->bios =3D kzalloc(romlen, GFP_KERNEL);
>       if (!rdev->bios)
>               return false;
> +     rdev->bios_size =3D romlen;
>
>       bios =3D ioremap(rom, romlen);
>       if (!bios)
> @@ -138,6 +144,8 @@ static bool radeon_read_platform_bios(struct
> radeon_device *rdev)
>       return true;
>  free_bios:
>       kfree(rdev->bios);
> +     rdev->bios =3D NULL;
> +     rdev->bios_size =3D 0;
>       return false;
>  }
>
> @@ -228,7 +236,6 @@ static bool radeon_atrm_get_bios(struct radeon_device
> *rdev)
>               DRM_ERROR("Unable to allocate bios\n");
>               return false;
>       }
> -
>       for (i =3D 0; i < size / ATRM_BIOS_PAGE; i++) {
>               ret =3D radeon_atrm_call(atrm_handle,
>                                      rdev->bios,
> @@ -237,9 +244,13 @@ static bool radeon_atrm_get_bios(struct
> radeon_device *rdev)
>               if (ret < ATRM_BIOS_PAGE)
>                       break;
>       }
> +     /* record only what was actually fetched */
> +     rdev->bios_size =3D i * ATRM_BIOS_PAGE;
>
>       if (i =3D=3D 0 || rdev->bios[0] !=3D 0x55 || rdev->bios[1] !=3D 0xa=
a) {
>               kfree(rdev->bios);
> +             rdev->bios =3D NULL;
> +             rdev->bios_size =3D 0;
>               return false;
>       }
>       return true;
> @@ -673,8 +684,10 @@ static bool radeon_acpi_vfct_bios(struct
> radeon_device *rdev)
>                           rdev->bios[0] !=3D 0x55 || rdev->bios[1] !=3D 0=
xaa) {
>                               kfree(rdev->bios);
>                               rdev->bios =3D NULL;
> +                             rdev->bios_size =3D 0;
>                               goto out;
>                       }
> +                     rdev->bios_size =3D vhdr->ImageLength;
>                       r =3D true;
>                       goto out;
>               }
> @@ -712,6 +725,7 @@ bool radeon_get_bios(struct radeon_device *rdev)
>       if (!r || rdev->bios =3D=3D NULL) {
>               DRM_ERROR("Unable to locate a BIOS ROM\n");
>               rdev->bios =3D NULL;
> +             rdev->bios_size =3D 0;
>               return false;
>       }
>       if (rdev->bios[0] !=3D 0x55 || rdev->bios[1] !=3D 0xaa) { @@ -742,5=
 +756,6
> @@ bool radeon_get_bios(struct radeon_device *rdev)
>  free_bios:
>       kfree(rdev->bios);
>       rdev->bios =3D NULL;
> +     rdev->bios_size =3D 0;
>       return false;
>  }
> diff --git a/drivers/gpu/drm/radeon/rs400.c b/drivers/gpu/drm/radeon/rs40=
0.c
> index 13cd0a6..1a6b5f1 100644
> --- a/drivers/gpu/drm/radeon/rs400.c
> +++ b/drivers/gpu/drm/radeon/rs400.c
> @@ -526,6 +526,7 @@ void rs400_fini(struct radeon_device *rdev)
>       radeon_atombios_fini(rdev);
>       kfree(rdev->bios);
>       rdev->bios =3D NULL;
> +     rdev->bios_size =3D 0;
>  }
>
>  int rs400_init(struct radeon_device *rdev) diff --git
> a/drivers/gpu/drm/radeon/rs600.c b/drivers/gpu/drm/radeon/rs600.c index
> 88c8e91..5e290cd 100644
> --- a/drivers/gpu/drm/radeon/rs600.c
> +++ b/drivers/gpu/drm/radeon/rs600.c
> @@ -1094,6 +1094,7 @@ void rs600_fini(struct radeon_device *rdev)
>       radeon_atombios_fini(rdev);
>       kfree(rdev->bios);
>       rdev->bios =3D NULL;
> +     rdev->bios_size =3D 0;
>  }
>
>  int rs600_init(struct radeon_device *rdev) diff --git
> a/drivers/gpu/drm/radeon/rs690.c b/drivers/gpu/drm/radeon/rs690.c index
> 016eb49..7692bc6 100644
> --- a/drivers/gpu/drm/radeon/rs690.c
> +++ b/drivers/gpu/drm/radeon/rs690.c
> @@ -805,6 +805,7 @@ void rs690_fini(struct radeon_device *rdev)
>       radeon_atombios_fini(rdev);
>       kfree(rdev->bios);
>       rdev->bios =3D NULL;
> +     rdev->bios_size =3D 0;
>  }
>
>  int rs690_init(struct radeon_device *rdev) diff --git
> a/drivers/gpu/drm/radeon/rv515.c b/drivers/gpu/drm/radeon/rv515.c index
> 1b4dfb6..991e7d9 100644
> --- a/drivers/gpu/drm/radeon/rv515.c
> +++ b/drivers/gpu/drm/radeon/rv515.c
> @@ -599,6 +599,7 @@ void rv515_fini(struct radeon_device *rdev)
>       radeon_atombios_fini(rdev);
>       kfree(rdev->bios);
>       rdev->bios =3D NULL;
> +     rdev->bios_size =3D 0;
>  }
>
>  int rv515_init(struct radeon_device *rdev) diff --git
> a/drivers/gpu/drm/radeon/rv770.c b/drivers/gpu/drm/radeon/rv770.c index
> 7d4b0bf..518dff6 100644
> --- a/drivers/gpu/drm/radeon/rv770.c
> +++ b/drivers/gpu/drm/radeon/rv770.c
> @@ -2015,6 +2015,7 @@ void rv770_fini(struct radeon_device *rdev)
>       radeon_atombios_fini(rdev);
>       kfree(rdev->bios);
>       rdev->bios =3D NULL;
> +     rdev->bios_size =3D 0;
>  }
>
>  static void rv770_pcie_gen2_enable(struct radeon_device *rdev) diff --gi=
t
> a/drivers/gpu/drm/radeon/si.c b/drivers/gpu/drm/radeon/si.c index
> 4681ff2..db28388 100644
> --- a/drivers/gpu/drm/radeon/si.c
> +++ b/drivers/gpu/drm/radeon/si.c
> @@ -6950,6 +6950,7 @@ void si_fini(struct radeon_device *rdev)
>       radeon_atombios_fini(rdev);
>       kfree(rdev->bios);
>       rdev->bios =3D NULL;
> +     rdev->bios_size =3D 0;
>  }
>
>  /**
> --
> 2.43.0

