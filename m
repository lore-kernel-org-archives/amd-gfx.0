Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA61606A330
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 02:37:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PiGzNwWb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2002F10E3D9;
	Mon,  7 Dec 2026 02:37:39 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011067.outbound.protection.outlook.com [52.101.52.67])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E3CC910E0E9
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 02:37:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UoIZCq8qOhsGpPUwWzY3y+DTAMqb36ARAj7sUDczqE/O21RJjn2r18Szt8Y0XsJ948fV18+yMBTdSBaL4G8chYY5SfrmJrM6zYVLiHM1Ew9Dst/4JEzT0lIJC3rUH4TjipO28JUqRztJNR4tWacf4TIqa082pZGYf5Up+LVNg0QNUUPAqBq8kMpU5WgihRwmxNjkhcNJgEZ1cI4tt0j+F7eLKm5Ge90tKuhlcVUCaKR1uI1UdAVUnpTGf6oOluJ949A5m9AfptuT54V//fghajBLLkC1/J5eifqiXJkX+xT+FOrmg+8hntDXEfN8mAbrsUJ73X/wd2ILCGPr7Eo5QQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/cjMqr1rTWsHeARAYTWwq8Zl+QIV7Cqxb9oGU4q+BHc=;
 b=JE12F70fH9qz/kS0h9iyNCLKD0xfCW6S4CjtdolzDig8J5p/G6g2ZWu5aUh6bjvJyk0ytRhOoUlO478XDbNbbtpRvZOvEQu2AhwQ8qq4GB2afx+qLIX50RuUEIrmCzvajHI9SC3lZ+ZXIJuV4Zsx2flcD8ZcRatcSgFeemCOzlTm2uyKSBxeaQzPTBYUmLnA1mlmnnW6CaqmYXorPQehnZegY2abhkp2naRmHn3lg6eMtGX4W/y63UDmQcZHT3sLO5uzpUftptbxz8FCIFEW38rKp3i86q1pdnBm0Va/4cJ8xdAuQjC3ziA4pRKC7isOMoIhI1z2ISs2yyZ5hLz49Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/cjMqr1rTWsHeARAYTWwq8Zl+QIV7Cqxb9oGU4q+BHc=;
 b=PiGzNwWb3z52fTgfYdLHYJxkUkUyP//TwkZBrzn5PMpLlvQomsV11LQo7d4ObRAZ4FTJtmJxGrIgmbay8edQ0JiKs82bk3I4bcsg/NijX/OXsXYnOAe4b9pgb3epZAQRyqRgpMWdvUM7vR7DYrpfj6T8uUZFeuCZkPSeed5KBWQ=
Received: from CH2PR12MB4168.namprd12.prod.outlook.com (2603:10b6:610:a8::7)
 by DS8PR12MB854423.namprd12.prod.outlook.com (2603:10b6:8:446::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 02:37:30 +0000
Received: from CH2PR12MB4168.namprd12.prod.outlook.com
 ([fe80::762:c8d0:c9ed:ebcd]) by CH2PR12MB4168.namprd12.prod.outlook.com
 ([fe80::762:c8d0:c9ed:ebcd%4]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 02:37:29 +0000
From: "Yuan, Perry" <Perry.Yuan@amd.com>
To: "Zhang, Yifan" <Yifan1.Zhang@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: "Deucher, Alexander" <Alexander.Deucher@amd.com>, "Koenig, Christian"
 <Christian.Koenig@amd.com>, "Zhu, Lejun" <Lejun.Zhu@amd.com>
Subject: RE: [PATCH] drm/amdgpu: skip PCI slot reset and resume if the device
 was not prepared
Thread-Topic: [PATCH] drm/amdgpu: skip PCI slot reset and resume if the device
 was not prepared
Thread-Index: AQHdgj2m3JOpmqzFBUuD7gWILJf1c7dMdukAgARrtlA=
Date: Mon, 7 Dec 2026 02:37:29 +0000
Message-ID: <CH2PR12MB41689CC3B3D9B9C57E35839D9C572@CH2PR12MB4168.namprd12.prod.outlook.com>
References: <20261202091435.3183770-1-yifan1.zhang@amd.com>
 <CY5PR12MB63691F27223CBF0DF2DC35A9C14A2@CY5PR12MB6369.namprd12.prod.outlook.com>
In-Reply-To: <CY5PR12MB63691F27223CBF0DF2DC35A9C14A2@CY5PR12MB6369.namprd12.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Enabled=True;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SetDate=2026-12-04T07:04:11.0000000Z;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Name=AMD Public
 v26; MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_ContentBits=3;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH2PR12MB4168:EE_|DS8PR12MB854423:EE_
x-ms-office365-filtering-correlation-id: 504a90c1-b4a1-4801-9f56-08df540b09f3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|4143699003|5023799004|11063799006|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|261026121527099003|261022105027099003|261026140227099003|261022075727099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info: oj+0EBN7YIw2cDzDCqayd8ky2QVVmtLfhYUsoUpOz3HXksL0sH8/UvmjLoWW98sbZf8KC/G2LJBMGWJsPwLShZv1p9LlpvBu5mVFMGUXOjHAxO6f22nsTmltj47yBdJgjMgJbjoogd3kwsJAxmkROSlPvTIOuyaHdeU8ZlSZzfV+2EXS2IBnoo4Ia4AUOGFdIF1ANnXDur4TG0PQu4i34LEaZU+A3eMi23ZxJI/5Q2l78xUn1D790lCTGwZe4OhgK4AzhxGnvxcEZH9KfGixvitIn71CrYXPFzyuxqddiJyqgInQnorOr0makHL5RhTMmE0OVo3mE3E7Lu/WtX6kQUUOUla+eHYx1egA5jE1q5/ZxZ7xX8Z2a2kvIHyX+YJrdGiA5kEW8VERZQba0ORDH6L/m0tH/kZGSJM+7/CQcD4FS5qNOUxMD9d0OV9eEqLM4uz9UouORcf1iVJW8fOl811OkmHht54Z16thz/h3Na8xjK9n9GXy/9JE4Khcc9cTsgCmdq2tEX03r9lsDqlYDbmltBJSrr/4NCml8tIbBlwlwmUbZVYsvoBVWKYWGQNsOrJf/clgJ6d62D9rm9OKaDiKfiRzBDHpnUpKUtmeTwcYkgUPsAhOS8mOgvr/Jy5bkN/NCEfr9twalSkKkZspZt0mzPS/2bCYaL24pAOuoUm6UXrino3LkC4VFg7fctt7I1uWNa4Rg5zX12Z1nw2OZ9aeGIwVFyw4r0MNguEQC2w=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH2PR12MB4168.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(4143699003)(5023799004)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(261022105027099003)(261026140227099003)(261022075727099003)(261028144727099003)(10067099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?LGyV5BFRcnZgONmmDIQKfzg/jO9S5waL9qL91OsO5R7niQhaiDsbivE5zoDy?=
 =?us-ascii?Q?GY0BgbHWRR8JoexpG0ZmBZzMGdJAa6zr0Gx4Y+gFPpzl5lS+vNUEetgUgTFU?=
 =?us-ascii?Q?QSaWz2LxEI6XMqOtE9XgaowGoOhILguwxXPsUk/paP2B/q82uIadxqxZC0di?=
 =?us-ascii?Q?Ob8LNIjXX6dKEIbBd2TItcmPc3gNuxrAwOSMeLDxadx/vYO08/xdPdmyAUKd?=
 =?us-ascii?Q?ob8txBlJmUzmmze1GGxQVugiluo8VXt7TD0b7BIk1oXmqZmYluELJlwf2zSM?=
 =?us-ascii?Q?AtOG7XpVZKrKk74Dv92miTmhHCswlzqFyU0r4oIQ7pSUWputwrUFPUbhyj52?=
 =?us-ascii?Q?KyMep/dVPRVc+jVJ7WitT6usb2J+iUrCU1yjxktgE3Yovxi6GZRE1eCA6Eub?=
 =?us-ascii?Q?Al6v3oJ7lgFMA6Z2N8sZ8RRCibhhMTWHhK8YmkXGps0/mV2jWyNraGQsiIaG?=
 =?us-ascii?Q?k0lF4AlWGA4tyLBW41vToytTDmLEx65RTYcJRiuxxAdiDg0+KJbqvJe36i5K?=
 =?us-ascii?Q?/dfSjMauNPbwt2pLuOthzHw+WRCRK3nbB6yyTOISFp2+2JB9w2S5jgzbtsJl?=
 =?us-ascii?Q?h4vL5ucZ+rNrhCj+pbtimRJS/RaWRj5BtUSUjSmnbqrs41ROPMJEWWRnBt2k?=
 =?us-ascii?Q?CEla+tWKyfh8WElMEDSELhk1ZpF0MVDoj+3p8KVrrFw/7XaHdUEbA5nUthyZ?=
 =?us-ascii?Q?b6OfJt1mVosTUG+y3xHb25pO9dxhSBCEVZfDFiy7aRNIVXD4XCQXB8YKHSsv?=
 =?us-ascii?Q?qDRKGqMZD2CCD4UUwkDRG3IwEd9t4FgJQtrz9iXYLrA95qziadrFR/DXxFYd?=
 =?us-ascii?Q?xx7B1e4IkaMNeyuf7UfNkeX7VSYTFnJzLdMcHO80lUP2EqeZ8Sry/AiQnZh8?=
 =?us-ascii?Q?6azaRgo+qKAQMTsdvVRQinROkmUcKG0ySpzUWWYcMPrnPtRzvG2uWMaww8p4?=
 =?us-ascii?Q?p5fU+h8u6c/bhpN76nwv1f5E/Ae6G+3mhC/oMpb30E/q/9XMdC3r+RcxSJ91?=
 =?us-ascii?Q?e1qM/c9ZtOvEeg9lW3+nuaGcQGLDCNj88SlkFl6YuxkSWllU6g8MmcwRrzwB?=
 =?us-ascii?Q?HQhfx9JN/rTF3M7h5tjZUA3/5kFqWk+JXdL7ZG0+PAwFUV3ufufYYydQskXq?=
 =?us-ascii?Q?L6mIoYZGPqxGb/u6AhIxRwvrRaWBbjs0RvFzzHtHPHMEbXdV60PgWB7oggNU?=
 =?us-ascii?Q?h5QE5cz5v03rOgXpexzBx+RLPAacBVAj0afK3belS24r5SI0lR5DouGymoFm?=
 =?us-ascii?Q?sz74LOGbzFGZpiyo0DG4EGCTywFUz5eywk0e9UF6xMdpkHZcAcipghp5Tnl3?=
 =?us-ascii?Q?wv6UKoWX/muIaWEkvUmDTgwmo9H45Pc+Zrc5E6WEwk3SPiH6zugmujgPpzvg?=
 =?us-ascii?Q?PLrTZ5uNzwOxKvM8nDi5P5vYj6IdLBka29AgQM9I30KZjJv7wKg9y1IDlXjD?=
 =?us-ascii?Q?5uqBoQw0JRhsHR0n2c/a/EDWtKO55C5ZUR0R6Tv9H7vpoPP6JCZ6QClFJm5Y?=
 =?us-ascii?Q?5n/tuq/1odsqaEgvfJ9HafItN5gj65StCCLjYk+6rqKkZsHWNcUye5l0wRE2?=
 =?us-ascii?Q?GzP8qTgcobX/cdoXeVZUwrvrnd5BLSgxaOiz7Z4Ek0gYkyK0aKBYUmMN85k2?=
 =?us-ascii?Q?SMy1jo2jMacUjM7UOczeHuuQp2kYKVWq7Jox8+41KG5x15xUEqCdlxJZXhEY?=
 =?us-ascii?Q?9+0AhtHOHzL9W8Xlp6qseeJKQys3+5rv3r5xwEp6As4T+tpu?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH2PR12MB4168.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 504a90c1-b4a1-4801-9f56-08df540b09f3
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 02:37:29.7161 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: YwYmmaad7NNEACOtZhLzwlgX+K63Jf3kq7yPx+5x55nuYJVRDDLylo6C+r+8FM7C3a+p3HDhk6c9NWLQ0veRag==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS8PR12MB854423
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

Public

Hi Yifan,

> -----Original Message-----
> From: Zhang, Yifan <Yifan1.Zhang@amd.com>
> Sent: Friday, December 4, 2026 3:04 PM
> To: amd-gfx@lists.freedesktop.org
> Cc: Deucher, Alexander <Alexander.Deucher@amd.com>; Koenig, Christian
> <Christian.Koenig@amd.com>; Yuan, Perry <Perry.Yuan@amd.com>; Zhu, Lejun
> <Lejun.Zhu@amd.com>
> Subject: RE: [PATCH] drm/amdgpu: skip PCI slot reset and resume if the de=
vice was
> not prepared
>
> Public
>
> Ping
>
> Best Regards,
> Yifan
>
> -----Original Message-----
> From: Zhang, Yifan <Yifan1.Zhang@amd.com>
> Sent: Wednesday, December 2, 2026 5:15 PM
> To: amd-gfx@lists.freedesktop.org
> Cc: Deucher, Alexander <Alexander.Deucher@amd.com>; Koenig, Christian
> <Christian.Koenig@amd.com>; Yuan, Perry <Perry.Yuan@amd.com>; Zhu, Lejun
> <Lejun.Zhu@amd.com>; Zhang, Yifan <Yifan1.Zhang@amd.com>
> Subject: [PATCH] drm/amdgpu: skip PCI slot reset and resume if the device=
 was not
> prepared
>
> From: Lejun Zhu <lejun.zhu@amd.com>
>
> amdgpu_pci_error_detected() takes the reset domain lock and halts the dev=
ice only
> when it votes PCI_ERS_RESULT_NEED_RESET. For a frozen error on an XGMI
> hive member without link reset support it logs "No support for XGMI hive =
yet..." and
> returns PCI_ERS_RESULT_DISCONNECT without doing either.
>
> The PCI core merges a DISCONNECT and a NEED_RESET vote into
> NEED_RESET and then calls slot_reset() on every device below the port, in=
cluding
> the one that voted DISCONNECT:
>
>   amdgpu 0000:90:00.0: amdgpu: PCI error: detected callback!!
>   amdgpu 0000:90:00.0: amdgpu: pci_channel_io_frozen: state(2)!!
>   amdgpu 0000:90:00.0: amdgpu: No support for XGMI hive yet...
>   amdgpu 0000:90:00.0: amdgpu: PCI error: slot reset callback!!
>   amdgpu 0000:90:00.0: amdgpu: PCIe error recovery failed, err:-62
>
> amdgpu_pci_slot_reset() tries to recover the hive although nothing was ha=
lted. When
> that fails it calls amdgpu_device_recovery_put_reset_lock(),
> which is an up_write() on a reset domain rwsem that nobody holds. This co=
rrupts the
> rwsem count, and every later down_read() or down_write() on the reset dom=
ain
> blocks forever. That affects GPU recovery after a job timeout,
> AMDGPU_INFO_READ_MMR_REG, RAS EEPROM access and other users, on all
> devices of the hive. amdgpu_pci_resume() releases the lock in the same
> unconditional way.
>
> Record in the PCIe reset context that error_detected() prepared the devic=
e, which
> means the PCI error path holds the reset lock for it.
> Without that, slot_reset() returns PCI_ERS_RESULT_DISCONNECT before it
> touches the device or the lock, and resume() does nothing.
>
> Devices which vote NEED_RESET take the lock as before, their flow is unch=
anged.
>
> Fixes: 785c536c31c0 ("drm/amdgpu: Release reset locks during failures")
> Co-authored-by: Yifan Zhang <yifan1.zhang@amd.com>
> Signed-off-by: Yifan Zhang <yifan1.zhang@amd.com>

LGTM,

Reviewed-by: Perry Yuan <perry.yuan@amd.com>

> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu.h        |  5 +++++
>  drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 24 ++++++++++++++++++++--
>  2 files changed, 27 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> index d6caf06c61e6..0c1f6b96b42b 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> @@ -589,6 +589,11 @@ struct amdgpu_pcie_reset_ctx {
>         bool in_link_reset;
>         bool occurs_dpc;
>         bool audio_suspended;
> +       /*
> +        * Set when error_detected() took the reset lock and halted the d=
evice,
> +        * cleared when slot_reset() or resume() release the lock again.
> +        */
> +       bool reset_prepared;
>         struct pci_dev *swus;
>         struct pci_saved_state *swus_pcistate;
>         struct pci_saved_state *swds_pcistate; diff --git
> a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> index ed632757e78d..5bb18065a471 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> @@ -6336,6 +6336,7 @@ pci_ers_result_t amdgpu_pci_error_detected(struct
> pci_dev *pdev, pci_channel_sta
>                 amdgpu_device_recovery_get_reset_lock(adev, &device_list)=
;
>                 amdgpu_device_halt_activities(adev, NULL, &reset_context,=
 &device_list,
>                                               hive, false);
> +               adev->pcie_reset_ctx.reset_prepared =3D true;
>                 if (hive)
>                         mutex_unlock(&hive->hive_lock);
>                 return PCI_ERS_RESULT_NEED_RESET; @@ -6392,6 +6393,19 @@
> pci_ers_result_t amdgpu_pci_slot_reset(struct pci_dev *pdev)
>
>         dev_info(adev->dev, "PCI error: slot reset callback!!\n");
>
> +       /*
> +        * The PCI core calls slot_reset() on every device below the port=
 as
> +        * soon as one of them voted NEED_RESET, also on devices which di=
d not
> +        * vote NEED_RESET in error_detected(). Such a device was not hal=
ted
> +        * and does not hold the reset lock, so do not try to recover it =
and
> +        * do not release the lock.
> +        */
> +       if (!adev->pcie_reset_ctx.reset_prepared) {
> +               dev_warn(adev->dev,
> +                        "PCI error: device not prepared for reset, skip =
slot reset\n");
> +               return PCI_ERS_RESULT_DISCONNECT;
> +       }
> +
>         memset(&reset_context, 0, sizeof(reset_context));
>         INIT_LIST_HEAD(&device_list);
>         hive =3D amdgpu_get_xgmi_hive(adev); @@ -6465,6 +6479,7 @@
> pci_ers_result_t amdgpu_pci_slot_reset(struct pci_dev *pdev)
>                                 amdgpu_device_unset_mp1_state(tmp_adev);
>                 }
>                 amdgpu_device_recovery_put_reset_lock(adev, &device_list)=
;
> +               adev->pcie_reset_ctx.reset_prepared =3D false;
>         }
>
>         if (hive) {
> @@ -6492,8 +6507,12 @@ void amdgpu_pci_resume(struct pci_dev *pdev)
>
>         dev_info(adev->dev, "PCI error: resume callback!!\n");
>
> -       /* Only continue execution for the case of pci_channel_io_frozen =
*/
> -       if (adev->pci_channel_state !=3D pci_channel_io_frozen)
> +       /*
> +        * Only continue execution for the case of pci_channel_io_frozen,=
 and
> +        * only if error_detected() prepared the device and took the rese=
t lock
> +        */
> +       if (adev->pci_channel_state !=3D pci_channel_io_frozen ||
> +           !adev->pcie_reset_ctx.reset_prepared)
>                 return;
>
>         INIT_LIST_HEAD(&device_list);
> @@ -6512,6 +6531,7 @@ void amdgpu_pci_resume(struct pci_dev *pdev)
>         amdgpu_device_sched_resume(&device_list, NULL, NULL);
>         amdgpu_device_gpu_resume(adev, &device_list, false);
>         amdgpu_device_recovery_put_reset_lock(adev, &device_list);
> +       adev->pcie_reset_ctx.reset_prepared =3D false;
>
>         if (hive) {
>                 mutex_unlock(&hive->hive_lock);
> --
> 2.53.0
>

