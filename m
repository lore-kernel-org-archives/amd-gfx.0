Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 070D8606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 13:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mail.etsu.edu header.i=@mail.etsu.edu header.a=rsa-sha256 header.s=selector2 header.b=GTcY6mFJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6ECF1112AE4;
	Thu, 10 Dec 2026 13:59:42 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11020139.outbound.protection.outlook.com [52.101.46.139])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A68C2112225;
 Thu, 10 Dec 2026 09:58:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RZgEF6gxBPEIv6rUG8SVF536LGBH8C8HkMYcr6XgcnORcl5lTq7hhJR0Djz+TwLN6leChKLlZGEvLt/maHVNs7EEl5b6Zi4OxMWk18dKV2GDurBjMILKEZFrqDwFKJnG1N/NMASowvH5mKF5YyPMA5UccmGYirEYDjNGgQr+sykrXfRuoErGWMMM9VjwVEyDV/g/K0az3QegcQlNtdG30P5dfRolenmyKsHNhaemdc6v0wsnnEBp47g+kMNOmZkpf/ORnIlPUSv/irLZPBWFRlhDBAOEdiqnhsnZLDpMSlq1fxNyko6VBnmA5s5aTQuB4410f8NNmt1R1S/2qp1xvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HRX1lLXYR+/uJI1vhfpxUuaAsJnbJ0bvLExvzULvYhc=;
 b=eedmMpbMe/gsrPUVHfWq/l6XvzB7vonlgunHm1yFlJJ9DDSXQOQa240rElMOj11Y1TG3MnTxEeXh/qcZXZE4RbexiIN/T9IlSoWO6M1E3M/MXlhhNPA4PgGnZcuUbnEfpg+8n/P0B3htusGoYtRDhG9QMVJXwIEakY7A0Ws4BDAKaAAI3xU0Py/3dtIkEe3zs8147+gO9KbJm6KLnOmaL2p/FIQAg1/urhVyov63JTywyBR0g5+K4wV3AnTZEtnH0Ww6OoK4bmJuRfzl9FBCnMapvjWocPWu94XPs+OmB74Tm3+W3DDq6Trni23FQyv/T8qBVGHIWNT1+11qrAk2wA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mail.etsu.edu; dmarc=pass action=none
 header.from=mail.etsu.edu; dkim=pass header.d=mail.etsu.edu; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mail.etsu.edu;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HRX1lLXYR+/uJI1vhfpxUuaAsJnbJ0bvLExvzULvYhc=;
 b=GTcY6mFJiMZKS+pwyJzMHPxOtbCNhEOJvHi80qYmD14x9DQ9CFQZtuV787NFoWaboIXyMhDpr6gpQNq+2ftZsbO/8228I7lGKUaOWK3o8k9AFj2kuruDinKG798TJx2+okckWAvFa32YCKvcTRlrWxVYK6X9g6dOqaNIsfhvoyxySiFZiz/QSN5or2REMiB360pbePP+T//CDlg+1XeEGsLBMI5S1pMka1g9MoysLjKIdUKpNdfu1U150x3b41VdIhYhOw1uNhXz0YsDXyVTpb7Cs0jvUnKvpL+uUsQ/KbDuuzoCx9aMSbfWwrQG9AV+RmfMKpyzkN2fgT6OQGSH7A==
Received: from EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM (2603:10b6:303:24f::13)
 by MN0P222MB0648.NAMP222.PROD.OUTLOOK.COM (2603:10b6:208:382::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 09:58:26 +0000
Received: from EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM
 ([fe80::273:2936:ba29:b9ab]) by EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM
 ([fe80::273:2936:ba29:b9ab%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 09:58:26 +0000
From: "Horne, Joshua David" <HORNEJD@mail.etsu.edu>
To: =?iso-8859-1?Q?Timur_Krist=F3f?= <timur.kristof@gmail.com>, Alex Deucher
 <alexander.deucher@amd.com>, Kenneth Feng <kenneth.feng@amd.com>
CC: =?iso-8859-1?Q?Christian_K=F6nig?= <christian.koenig@amd.com>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Lijo Lazar
 <lijo.lazar@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 1/4] drm/amd/pm: move smu8_populate_umdpstate_clocks()
 up
Thread-Topic: [PATCH v3 1/4] drm/amd/pm: move smu8_populate_umdpstate_clocks()
 up
Thread-Index: AQHdiI0Ap5SKMo7Z0ky7Tk49W/fLLA==
Date: Thu, 10 Dec 2026 09:58:26 +0000
Message-ID: <EA2P222MB066451190E21F94C2F79C6CDE0542@EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM>
References: <20261205-smu8-overdrive-v3-0-46890aa116e7@etsu.edu>
 <20261205-smu8-overdrive-v3-1-46890aa116e7@etsu.edu>
 <22362c7f8f4f62cd927765756d1c7ddb70867648.camel@gmail.com>
In-Reply-To: <22362c7f8f4f62cd927765756d1c7ddb70867648.camel@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mail.etsu.edu;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: EA2P222MB0664:EE_|MN0P222MB0648:EE_
x-ms-office365-filtering-correlation-id: 9f5a9896-b30b-40ac-2fe0-08df56a422cf
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|7416014|23010399003|1800799024|786006|366016|11063799006|4143699003|18002099003|22082099003|38070700021|56012099006|10067099003;
x-microsoft-antispam-message-info: Ev71pp6VF4V950vIeXwrjiArqtitVhlnfNZDNlXL93hIhCyfTf+UxaYaR5MkwAmRXWHh7YDE3SobTbyYQkfTwvcLAD44nwoEg5KPnOVj3bJM9j3InVTTxsf3oYumo1tB0bko3a0EPpgtGVKeA42zg59UKOXNdfRaGfvm51950rdhcBhGLd7M9SLSVDgbu+qta5tvhZ66i6TzE+TASuJgK7gplRoYvclKqV6+YAILlovinrayWCUWiUXJQeh/EwdD9tC3tPfsiTt0J9XBnybrCJYCUONh0M+lg2MW2CMS0RJbipsRX+v+lg+0Sg/mpAl8Sf/SR8FhbHRckxj2UGcf4o4mdwDm5OvHfB0E2OYXVvOqeS/6J0oKTMoTLHl9GtLMwAvXIN7quFy/4LzmV8urARvn7o1FFJdHizLEDTfqm+lScOaKsEK24kIh3YoowSgGAVqOhTy+ZRGa1QGDvrpcCLJYP+XyrxCVLMp3uLiR0ZOkpEgklFMP7MK4kJDAxFFgLFmoLCD1TXqAI5wZzXlMA4H2+YADu1JGZR3yuHth2LpjDD7L2F7bNg5tB83VtfcA/zYxnyKGq8itxN0o/786q7l3HHJl0y9L4RVWVrGy9rG9bIFt22MEb3Qc5uQxRr7eetVn/8NnYOJbg5oxY7oF+ky6ehbzLwgP0FLNZkSmMg40+CTf5smEqiHnaTuOTSQPeFaNCVn7lBHyoYxAlu0YzhZSQXUjbDHGif4kSYs3AC8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(786006)(366016)(11063799006)(4143699003)(18002099003)(22082099003)(38070700021)(56012099006)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?BcuTnh5dS4qkhLKTT+tS+e6+V2kvP3fmyZ7OMpDBI0ClffxlvJzY7y9FsZ?=
 =?iso-8859-1?Q?tZDDQqPt5LEvycizt70Hdy1+O9GJu7kMHOcUFb1EOuO/6Wx2HDW+/9z486?=
 =?iso-8859-1?Q?OHi/1JLOU1ixDVGzTXQ2TRqWV9mGtNZ6X3Dhn/xp6ukKNZA1IHS/a1TRGW?=
 =?iso-8859-1?Q?t23p3dPFwqB5GGhz13HTL96RLxQ0FoYW4UwzrNJpcxOxWZQsyT+VCQxqbt?=
 =?iso-8859-1?Q?3s658wLh9gGjRm6MPnisUFU44YblYeWfFUNeWfMf9XMsDOrvtmvgOWn34J?=
 =?iso-8859-1?Q?TwDJCIvWIs9KnsejnHCzk1YoWrPOs4SghTzUCT105vo1JrirVPIXz9nEMF?=
 =?iso-8859-1?Q?M3DDmD01HplzovDTzNUeCANaB+7HZUoo3QdldSPPPAoz3RF/5XDd1RFoHW?=
 =?iso-8859-1?Q?wa6iSC3aq6tjAruziE4peIzEYfPhwxmd5wC4kRjuLG4uk3uZjB1Yzh1GqK?=
 =?iso-8859-1?Q?Mmtz0Yhu44Xii49AdkJJbiCoGX/EGFhFKHlgYvsDI/m9fVltBlN81L+ywN?=
 =?iso-8859-1?Q?uWJuMWHR718WJUr6yxz3LVZ8uiZ+Xz8/7k4qkyoKxNfdvNwXMHe4Crt/fm?=
 =?iso-8859-1?Q?hXQQDQhpC+yCXVlwj3djbHZhadwg6wIjmN8mT9OizQZttwNPqfA+gw6/a8?=
 =?iso-8859-1?Q?r3xVR2afCi9Ekg0xxo4tjaE9wEPNpD0R9TryczABIQWfqXKO34SXSLupBk?=
 =?iso-8859-1?Q?RnQMXkm3DMG7oFZxGGYruPgcKmciZJS5eSrBhWfpxRESmvygehudofD/ig?=
 =?iso-8859-1?Q?5fKM67lRg0TeNETZlTM4hnAW/qZ967oVSqw7SgLt9JyWYaqTHDLuFEJd66?=
 =?iso-8859-1?Q?9Q7Nn78zPD+BxQSIvvKIL/TuL/UxYJBgODgmAuFCtDYYS99B5y/KfvDk5D?=
 =?iso-8859-1?Q?Fx3/GIMQtQXBUw3OFEQkxuBr8w+oTs+5BJVQFF3dWXwyBaIsgeNM9yZFYK?=
 =?iso-8859-1?Q?t5F9j6Z6gwgzJYvVdRukY603jLNolrDokq6z5yl6kwLWcG2kotHJVlIviG?=
 =?iso-8859-1?Q?CdWqdBwl+En8b3ATqOI8JSJDB6dMRu80ndtme/8rMQishKDD+5X0waAc2/?=
 =?iso-8859-1?Q?k5IAvIVGk5oJ1tbmU0ACt9Avy7xCsoJfeE6KjK4NTNq3GN43qkUikeHn2Y?=
 =?iso-8859-1?Q?5eVBcvqBXdvEiDs8FCjSWh68engR2zVG0p5uT3q79QT3rvx/O95ubc3CTB?=
 =?iso-8859-1?Q?XSOgOdpKlInDki/Mpc06yiQoDPPPp4lf73LhRs0CUkMNd+vrUNx5rY5HyH?=
 =?iso-8859-1?Q?l2vJymW4EeHypwiVaFd5HAcflmi7UHTVq0PYBw4TnITNTjKreqfpKoSzzH?=
 =?iso-8859-1?Q?eAK1tCoJf7JZ5pUDqthszbkRs9GplfyIzTv+4hV/ZGfbazsBDP930ByuHh?=
 =?iso-8859-1?Q?yDtf2v1aEG+aCnZShDS+363MAd+5LtH5jfYQaEV8j9TddYt+ufLFL2+ji6?=
 =?iso-8859-1?Q?+ZYz5Yluf0OZ8nXaAWwOfVrO2W/b7IR5Icd5FicjznEIZ/WLH0V/GIyLf/?=
 =?iso-8859-1?Q?udNhz4wDkZKvaXZDKdI8t+54MjbiWIgDNcjTD2p8HWIK2pWHMmOWokOHbc?=
 =?iso-8859-1?Q?UW7LyHn2XzijYGH6cjXtsYuRpH4Jxy7ul8T2/CXqywU79fKEdHcPlWGLwa?=
 =?iso-8859-1?Q?zBOXqHe43pjjINS+DvU9fck/B6tdzVhC//10dq4RIjk/oluXrs311aytio?=
 =?iso-8859-1?Q?vJ7nIRh9D4W6cV0VsWI5lOc3uWYozntL4z4pUu8y0bH3toXWg8qVznr22S?=
 =?iso-8859-1?Q?q+HJgby9TgY3bhyHgoTfsWvOFW6K3VvjIsNyASCtBuSLZj?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: mail.etsu.edu
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f5a9896-b30b-40ac-2fe0-08df56a422cf
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 09:58:26.7824 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 962441d5-5055-4349-bad3-baec43c3d741
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: a2jgfjZJT2RnK1Kftq4G6LaFu9iVYKBkCmTF+RPT0z9AveCfQjfDU+62Nx5f5GjWhEq6hjvzzBajxuawX1zszA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0P222MB0648
X-Mailman-Approved-At: Thu, 10 Dec 2026 13:59:41 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> I would prefer to just add a forward declaration in the patch that will=
=0A=
> use this function, in order to avoid the extra churn.=0A=
=0A=
OK, I will drop this patch and add the forward declaration in the patch=0A=
that calls it in v4.=
