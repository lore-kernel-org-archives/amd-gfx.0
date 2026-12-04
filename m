Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 008B0606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 07:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wPdrmD6V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9652A112B55;
	Fri,  4 Dec 2026 07:04:38 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013056.outbound.protection.outlook.com
 [40.93.196.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E10DD112B55
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 07:04:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wBrt+PQue0eCqAhiHpf75GZNeJDytVlg0al6Y2MctGznrpe3675twLQqaaVxSxZIbCzRA3QJm/6WBkEj0fmliP+wm7X0pcIVHKPHJWXlRgC7m/wCmkOQ7WK8HUOKtBXpAdy/bSWFKqPMZp3ikYub+7Jq6qEffeUnnUQHH68YRb7aPjzK0V9luB8KKFPpBLPqr16ZR/B1IedyLA7YSTN6hIM38ynulW+Xzbb2cfdCuCKw9320M7YLwolIY7v9t5n6tNDjzDWZXyYQg6S5dg2nUM3R+c9TyFjrvftkPF1ft6IccnBsrAdwrDjUo3qwBnWiwo5WBvSib3q4NG1vZ9TZyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EJq3hvcEdL3e3xTLNdZE/QS2YddmrtUnsjauuklN2a0=;
 b=W5BOeHboGyDaxh6K8Ew2uEU1WrtLgjZ8LM1beffJNv6Com4fci69Vx8XOhBu8cA+dUy4liqOJXud0U9ujcQq1MI841Vd3h3yCPVHC1FAUQECy1vjRpKOyVChJkaVrEcAy1qAFii3Htys6FJ3myIWxvxw25abur/tFzVdDWY7S9YTsSpzp5PhbWhGSe/+lChnbn7JRUFe7EW3sDwTxfzC3CIzT7nxQ2mfsUtw2jhz9oZl9tehj8DUAhKy6Wc4675b6xjrqpSzM/W+Vc4+98oSiIbRxJncOjW7gMIjsHEIpCigC528Grf+SuDATALf8OmyOjPGlt4NOpMbgPUAeXW36g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EJq3hvcEdL3e3xTLNdZE/QS2YddmrtUnsjauuklN2a0=;
 b=wPdrmD6V1wDxaI1k1MeDBTIsA6B2UgDwb7rSTC5IO0eXfzArLzKQ/pbg4au5J80Gl0lgO2l6e7fnMzY2Pw2n1DNyjjAPa8M9H5So2T/h7P3HkxJrMIM9Y+WVPXGHNEZgpaQDQHoimoWsR3YZZNeVMbmyHoNRoPvR79UpaBqg/mA=
Received: from CY5PR12MB6369.namprd12.prod.outlook.com (2603:10b6:930:21::10)
 by SA1PR12MB9472.namprd12.prod.outlook.com (2603:10b6:806:45b::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 07:04:26 +0000
Received: from CY5PR12MB6369.namprd12.prod.outlook.com
 ([fe80::e019:4cd0:8259:f6b8]) by CY5PR12MB6369.namprd12.prod.outlook.com
 ([fe80::e019:4cd0:8259:f6b8%6]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 07:04:26 +0000
From: "Zhang, Yifan" <Yifan1.Zhang@amd.com>
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Deucher, Alexander" <Alexander.Deucher@amd.com>, "Koenig, Christian"
 <Christian.Koenig@amd.com>, "Yuan, Perry" <Perry.Yuan@amd.com>, "Zhu, Lejun"
 <Lejun.Zhu@amd.com>
Subject: RE: [PATCH] drm/amdgpu: skip PCI slot reset and resume if the device
 was not prepared
Thread-Topic: [PATCH] drm/amdgpu: skip PCI slot reset and resume if the device
 was not prepared
Thread-Index: AQHdgj2mcvLe98A1DkuHf/WLCUbesbdMdtLQ
Date: Fri, 4 Dec 2026 07:04:26 +0000
Message-ID: <CY5PR12MB63691F27223CBF0DF2DC35A9C14A2@CY5PR12MB6369.namprd12.prod.outlook.com>
References: <20261202091435.3183770-1-yifan1.zhang@amd.com>
In-Reply-To: <20261202091435.3183770-1-yifan1.zhang@amd.com>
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
x-ms-traffictypediagnostic: CY5PR12MB6369:EE_|SA1PR12MB9472:EE_
x-ms-office365-filtering-correlation-id: 0c1a69d8-5732-4139-0298-08df51d4d58a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|11063799006|5023799004|18002099003|22082099003|261102123227099003|261021123027099003|10067099003|56012099006|261028144727099003|261022075727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261009223027099003|38070700021;
x-microsoft-antispam-message-info: GQSO5lUBJ9svBDV68dkMq8nmk6qYr92GLJRE9QyPGcTxr/LxOiW+YbyMELq3gjJUHgLW+JJKLhkOZahjUmjRR05bFDX4/+6KLg/Nd+iYE0R5xCWeAi+Ibs8Jg78duGFa74/OEOQv6ezvRlAg7LdAjIyS+3sYsXVcdKVHpVPNMLhCzrGH0FjbDJeZyjW+HbXQp+/QrGCzLcIwUjkuwIH4laG+DTy3ejMIBt3FXmZ69wfs6LtYszs2xPNpPUK+JW1VUSTJoYti44oP2f7ayGGxIOAwP2L7P/Whd/aRlo8FOuP4Wiq+MoKOj47rco4kZCJq8gOpwxWYVJa//PacuO5MWHsr8GDvVvlIasYBPSeBps3QJbSGSJEmXzUQikzBOy4ls7kutO/i7XAZBHmT5npU/wszmcp//WoxS2kHhGapJcvDlullxDOMU1z5kpRLgTySf9d/SEjUEw+QmiOE3Q7ZnhOrzfuXFC8ThFkedIAySfguWl3kzwVSj4PG7OV23oQ0WXYlIMFiWFuirb13Jf+99WMVhfeOEZ2+/PpQTO2jnK9VLwVEXj6STjZ6UdXqe8PpaVgxVhNWGpCoveYJfiTd6RutEnDSmKz8ZzlZ7uzj3/xZ2rDKmVjgLg9g1V+FsLZwSRmZRLrPl3tAcmmk+ucmrUjDWS66prlVX/6RRTsvXRbVggPmpbrDUYtSF1PDwhnsKxWwNFw/iwhMPDCE8krPNdh8fBGXKO1P6NEL1yLcQsM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY5PR12MB6369.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(11063799006)(5023799004)(18002099003)(22082099003)(261102123227099003)(261021123027099003)(10067099003)(56012099006)(261028144727099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261009223027099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?qtuifkT/WEYIaSFYpfm47+g4BXbbAKyhxNc/xf97MNk1OCJ9zy8uS26NShgJ?=
 =?us-ascii?Q?qLNZd48rrsfpqqTm+I3lOiUqqpYF3W2gcAOqKYqNAr7PUrygakG0pjwo4D6K?=
 =?us-ascii?Q?6XHrIxbbNRtnX8Z7+/ABS8e9xZSYl/FtEDOx6uqTgKSNRBLT047Ei8su++1o?=
 =?us-ascii?Q?49V0MIrKAzaNWy+a2MO+B3JqhhWMt9EKFGJ5DVdlqw7axk6n5IJXf3rUMuId?=
 =?us-ascii?Q?z4PG7arlUTKtPg63IFN+PHjM/YfVDaTi81PW5+8gD5CPUiRZmHjOQJ7I5N4t?=
 =?us-ascii?Q?68E72xbNCx4FmbCxkKfViU83rjN/a/ll57QeZ32m1FTpKNJGHUoRFk1re7Ir?=
 =?us-ascii?Q?7kdGVcMtF7Ho713Dn/tBM2+MX1UuYbTu8yUV96mUSb+FUz31tTR+kY9s4NsC?=
 =?us-ascii?Q?4vJKNPtII3baLED6qjsb8JryyXQFN55hfFgubq8bgoEnqZ8LU7NU+2tFktQE?=
 =?us-ascii?Q?eLlE8or7Dh2zqoX27MAaGO9LeRnOBh7hcUbgtDGJMzoPR+jzKxpNreqZkS0I?=
 =?us-ascii?Q?wfQJHZwoXqJ4dm+I7RXEwR/FycwqvAl5eeJLMGxmc64f7tl9SpkxCMNWpXUM?=
 =?us-ascii?Q?9In6Y0D4AHKF7MHpomxLyRPvogg7x0M60tMkam137m0y6eiH9jLvazFVP19g?=
 =?us-ascii?Q?6+46/MN7dXm10R+RYEMw+rNcPxiBbG091S9sbEC+07BgtbqHwCawp74pdy1b?=
 =?us-ascii?Q?ORl9+vD5xx1lxPob/6RTSxlWgK923Xcr+NrQh8GJcFaK22SwOT3A81UHhM0Q?=
 =?us-ascii?Q?g/q3dFmZnpptfCyH4vUFtKsnrVix1K18dboiPUVI4vnAztSM4W+SSiT+pcpm?=
 =?us-ascii?Q?TN1Vg7kA7/Dhsn+IJ2FLVikRJ6SUNBHM8hdUHvcJwIlEOmqAVNa/TOqKh/J1?=
 =?us-ascii?Q?vM+7V9YasvbNCD7FqpLO+X0ZEblMyb3GtTh0EgrrgQjJphDyLbUNT1dWGG6I?=
 =?us-ascii?Q?dX0oKDnw86/oAMl4KR9Xq3ZX3jL/BnltMdCb4OwA7YQW80/ael8t37dT5fcg?=
 =?us-ascii?Q?5gNaRQWDT88Y6fkpFzVAXj11RJIVGvc7OzUbQsV6bo9lx5FwK7UN+AmLuEU1?=
 =?us-ascii?Q?aZEHyK6kj6lPzsFxS0IfkDDwfo5a1U8auC2ju/gTVJzQWcpcjfmpzR8Jbzmh?=
 =?us-ascii?Q?shR9lG87497nZyZxEFDqriuKw/Y6KtuvbBgzl08b0RjUtsiE7k8QeK+SLxyM?=
 =?us-ascii?Q?wyFLUiFpmgX9oWOF5QAa0FjbpmmDv4kQTbT3RY8hX5Igpgcb+bXEyUOy1OnE?=
 =?us-ascii?Q?NR+e7YORUZY/5fmJCfTs8luZu1mZIDFl57m1JWZ3kkOyQnyepjdOLVZFbtbn?=
 =?us-ascii?Q?MZVq2Bl68zRhaEmf7KNl4jE0d2CMf/ksJIkl0Ep8JRsHkJkM6ew6V6keoXJh?=
 =?us-ascii?Q?b2G4q9Ay3T00XUto3VEneYfBIOqaM277r9oVgjG+U6E2GEUbRdYQoOdgBTX3?=
 =?us-ascii?Q?Qn25ikoKd2Rzn35YHs8YmMQ/04EY3LvNIqlGJN9jyTUbqWsPQBkf1z0dLe2R?=
 =?us-ascii?Q?Qo+mNiyce9CZ8OGbVb0/Bf/WXcFY2yc5JXRZr0iCF/8rX0dvsPfgtibH5Ay1?=
 =?us-ascii?Q?MvTnJCC69t8lvhczsb0FbiiAuRElgP7Rexbl9zW6YppDrK5jNUACCZquM8/8?=
 =?us-ascii?Q?Pty9c/AwBdhBd7PmX1JdsdXc1sxPc8s1iD2ybURxLxoqK1j6DElfTJHr6DcJ?=
 =?us-ascii?Q?bOqExNjjU4aH4TGhGPJrf9PrsUERXKdPUtgnNxDBB94ZlBvL?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6369.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c1a69d8-5732-4139-0298-08df51d4d58a
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 07:04:26.6879 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 54oISe+S5DPhlk5//cC1MojXRZReILnDtM3kDNc6xNVNr2YK4nEJHi9/MTv06yoD
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB9472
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

Ping

Best Regards,
Yifan

-----Original Message-----
From: Zhang, Yifan <Yifan1.Zhang@amd.com>
Sent: Wednesday, December 2, 2026 5:15 PM
To: amd-gfx@lists.freedesktop.org
Cc: Deucher, Alexander <Alexander.Deucher@amd.com>; Koenig, Christian <Chri=
stian.Koenig@amd.com>; Yuan, Perry <Perry.Yuan@amd.com>; Zhu, Lejun <Lejun.=
Zhu@amd.com>; Zhang, Yifan <Yifan1.Zhang@amd.com>
Subject: [PATCH] drm/amdgpu: skip PCI slot reset and resume if the device w=
as not prepared

From: Lejun Zhu <lejun.zhu@amd.com>

amdgpu_pci_error_detected() takes the reset domain lock and halts the devic=
e only when it votes PCI_ERS_RESULT_NEED_RESET. For a frozen error on an XG=
MI hive member without link reset support it logs "No support for XGMI hive=
 yet..." and returns PCI_ERS_RESULT_DISCONNECT without doing either.

The PCI core merges a DISCONNECT and a NEED_RESET vote into NEED_RESET and =
then calls slot_reset() on every device below the port, including the one t=
hat voted DISCONNECT:

  amdgpu 0000:90:00.0: amdgpu: PCI error: detected callback!!
  amdgpu 0000:90:00.0: amdgpu: pci_channel_io_frozen: state(2)!!
  amdgpu 0000:90:00.0: amdgpu: No support for XGMI hive yet...
  amdgpu 0000:90:00.0: amdgpu: PCI error: slot reset callback!!
  amdgpu 0000:90:00.0: amdgpu: PCIe error recovery failed, err:-62

amdgpu_pci_slot_reset() tries to recover the hive although nothing was halt=
ed. When that fails it calls amdgpu_device_recovery_put_reset_lock(),
which is an up_write() on a reset domain rwsem that nobody holds. This corr=
upts the rwsem count, and every later down_read() or down_write() on the re=
set domain blocks forever. That affects GPU recovery after a job timeout, A=
MDGPU_INFO_READ_MMR_REG, RAS EEPROM access and other users, on all devices =
of the hive. amdgpu_pci_resume() releases the lock in the same unconditiona=
l way.

Record in the PCIe reset context that error_detected() prepared the device,=
 which means the PCI error path holds the reset lock for it.
Without that, slot_reset() returns PCI_ERS_RESULT_DISCONNECT before it touc=
hes the device or the lock, and resume() does nothing.

Devices which vote NEED_RESET take the lock as before, their flow is unchan=
ged.

Fixes: 785c536c31c0 ("drm/amdgpu: Release reset locks during failures")
Co-authored-by: Yifan Zhang <yifan1.zhang@amd.com>
Signed-off-by: Yifan Zhang <yifan1.zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h        |  5 +++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 24 ++++++++++++++++++++--
 2 files changed, 27 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdg=
pu/amdgpu.h
index d6caf06c61e6..0c1f6b96b42b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -589,6 +589,11 @@ struct amdgpu_pcie_reset_ctx {
        bool in_link_reset;
        bool occurs_dpc;
        bool audio_suspended;
+       /*
+        * Set when error_detected() took the reset lock and halted the dev=
ice,
+        * cleared when slot_reset() or resume() release the lock again.
+        */
+       bool reset_prepared;
        struct pci_dev *swus;
        struct pci_saved_state *swus_pcistate;
        struct pci_saved_state *swds_pcistate; diff --git a/drivers/gpu/drm=
/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index ed632757e78d..5bb18065a471 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -6336,6 +6336,7 @@ pci_ers_result_t amdgpu_pci_error_detected(struct pci=
_dev *pdev, pci_channel_sta
                amdgpu_device_recovery_get_reset_lock(adev, &device_list);
                amdgpu_device_halt_activities(adev, NULL, &reset_context, &=
device_list,
                                              hive, false);
+               adev->pcie_reset_ctx.reset_prepared =3D true;
                if (hive)
                        mutex_unlock(&hive->hive_lock);
                return PCI_ERS_RESULT_NEED_RESET;
@@ -6392,6 +6393,19 @@ pci_ers_result_t amdgpu_pci_slot_reset(struct pci_de=
v *pdev)

        dev_info(adev->dev, "PCI error: slot reset callback!!\n");

+       /*
+        * The PCI core calls slot_reset() on every device below the port a=
s
+        * soon as one of them voted NEED_RESET, also on devices which did =
not
+        * vote NEED_RESET in error_detected(). Such a device was not halte=
d
+        * and does not hold the reset lock, so do not try to recover it an=
d
+        * do not release the lock.
+        */
+       if (!adev->pcie_reset_ctx.reset_prepared) {
+               dev_warn(adev->dev,
+                        "PCI error: device not prepared for reset, skip sl=
ot reset\n");
+               return PCI_ERS_RESULT_DISCONNECT;
+       }
+
        memset(&reset_context, 0, sizeof(reset_context));
        INIT_LIST_HEAD(&device_list);
        hive =3D amdgpu_get_xgmi_hive(adev);
@@ -6465,6 +6479,7 @@ pci_ers_result_t amdgpu_pci_slot_reset(struct pci_dev=
 *pdev)
                                amdgpu_device_unset_mp1_state(tmp_adev);
                }
                amdgpu_device_recovery_put_reset_lock(adev, &device_list);
+               adev->pcie_reset_ctx.reset_prepared =3D false;
        }

        if (hive) {
@@ -6492,8 +6507,12 @@ void amdgpu_pci_resume(struct pci_dev *pdev)

        dev_info(adev->dev, "PCI error: resume callback!!\n");

-       /* Only continue execution for the case of pci_channel_io_frozen */
-       if (adev->pci_channel_state !=3D pci_channel_io_frozen)
+       /*
+        * Only continue execution for the case of pci_channel_io_frozen, a=
nd
+        * only if error_detected() prepared the device and took the reset =
lock
+        */
+       if (adev->pci_channel_state !=3D pci_channel_io_frozen ||
+           !adev->pcie_reset_ctx.reset_prepared)
                return;

        INIT_LIST_HEAD(&device_list);
@@ -6512,6 +6531,7 @@ void amdgpu_pci_resume(struct pci_dev *pdev)
        amdgpu_device_sched_resume(&device_list, NULL, NULL);
        amdgpu_device_gpu_resume(adev, &device_list, false);
        amdgpu_device_recovery_put_reset_lock(adev, &device_list);
+       adev->pcie_reset_ctx.reset_prepared =3D false;

        if (hive) {
                mutex_unlock(&hive->hive_lock);
--
2.53.0

