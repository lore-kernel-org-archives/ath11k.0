Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CFDA606A31D
	for <ath11k@archiver.kernel.org>; Thu, 17 Dec 2026 03:05:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WQOrInR6;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kY+sZwVS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H0wHQWPx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1KZtQGjD2YTgePCeYBrWsbTtr1w7Ur1lxdfepBikjDg=; b=WQOrInR69V2C6p
	z8Z63GaGtHjz3ZX4K5S72tFWc4H+ZaWGSarSEsyug9nQLBNp2HlLfSnjWIlisQZJ1tGoXvsz2/mMg
	n7iHhxPHyvTK8/caVWJ2gItpj+3dGefRupuo/KOVkWOlhzPKMBPqJq1CKV7Eu5titlfxytixZV56D
	kwJEjuM7SG2B2TnU1VDLd7d8mqLArTojHBfoap18bU68l9PU805vdP1UhG1OZCAJxgcScd73CwdpD
	XDv3jvScT/kY4ONzZPxlcpzAQBwBtA2DIyWh/S90m0F0XwAuaEEWveFOEHn3nTR4QBbt9H2D3ZrjO
	MUM+clmcgLgfLMqY7+5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe1oZ-0000000FbVL-3Mvq;
	Thu, 17 Dec 2026 03:05:55 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe1oX-0000000FbUK-3yus
	for ath11k@lists.infradead.org;
	Thu, 17 Dec 2026 03:05:55 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNu9Rf966104
	for <ath11k@lists.infradead.org>; Thu, 17 Dec 2026 03:05:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1KZtQGjD2YT
	gePCeYBrWsbTtr1w7Ur1lxdfepBikjDg=; b=kY+sZwVScyS1p3YHokqKNzxBm0/
	2ptdMPNA8KXVna6XicE2kSp+H2F0YXGmQ9xPxgrewFhZyhuIS1NuQcMZTlTuCOhA
	IeuB1yruPWYZDw2noqGKz1zwvQk9RHkAGPb1OAldZoPShH2bsy5Vh3pt83TDny5w
	8Z5cUENDxFV5iXjdI2hCBNGfgNAcc/lGt6dK10kbakoch4dQqn+m+aISrEXsqca+
	+r78vKfrSMyOIXHIcpZkzDkUNCeQoo909KrTkxKNGAqudsxpXqh4lNuTjUVgwNc3
	b5X4ksQUkJpV4mNcq1uw+lbSzPUj7OEzebOLLsuRK8jYPnhqSVjZ4bjD/Ug==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbj4dm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Thu, 17 Dec 2026 03:05:52 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b960b7c547so289815a91.0
        for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 19:05:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797476752; x=1798081552; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1KZtQGjD2YTgePCeYBrWsbTtr1w7Ur1lxdfepBikjDg=;
        b=H0wHQWPxOxd8QrO9rjxCurblyL/0JteAnDCkQQNiFypSU0Y4t4l8BziKfD37o0TqiD
         ec5bn4tEI2CxD3ZsyBU82IC11YXXbODTwdnbtpXZrkDkEFgCCxBq5tMC262YezfkyRye
         +i3GldTojRGNoiy8xYT+GRPYD7q7qgzi5CJo8FSVcYW1675U1tm1zTouYuYpNDK4SO7J
         p+ijQ9Yq52t3oRUOlVYdBRX6ExjjX0DpCMEV/TqXiryGKD4zYvUtcSghhHmPz+u+FYS6
         erltwDRGekec5YKr8fuMB90RrGkNG3ig/U8HLmELqBwO8jLqzWyncrl/39SekTA2Txz4
         kIKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476752; x=1798081552;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1KZtQGjD2YTgePCeYBrWsbTtr1w7Ur1lxdfepBikjDg=;
        b=GD2b0tsYeErYUsmlplw9Ey98vxXtOlQwnzJsnaMDMqYXdlnl2xdN3bhqFYZofrWADT
         LMe5wIWR+Y37Fu36yKw+Q98EHOQlNPEEoXgLe2BZBhbVapphlyRtamel+z0CbMnE/YSl
         aM10BoduLiHCQD2oJ6nId4ShyoPkMGjZpenzmBWuSfpYoPnKyvI2wosz3nivZTuKtOGt
         sKZiZ7pamBBHJNS7MaS9qVK6xNjTaopMLuqaHL5wUNXq8PsyVm+E3fDzeAcax3jGSCbk
         FO96HEKyYbzbhZf1sMFYqtmmgnEUl+OL9AYF/lnbp6+gzk677ZEPufuG0+aT4ExWknCY
         2S2w==
X-Gm-Message-State: AB4q+uHzHOty/Ls3C+hGRNaLdZvTzDTQSXTF0SZbnjZEM9f5OVJOGop+
	xSWiOp2axJbTVfWbtfKlV8k9LZB7hHR1K/WxcBfV3ZirIgEhVsMWkH8VR1kaHmGZ/zLdfyH3gLi
	W6oe0BihwI9dFMY/ahu7zxo+LQFd3MnCy/P8ELZlSa5bsR4Zvlsuds4HpvTQV9y5N
X-Gm-Gg: AZFdTZd/b0xGt0i1y3Z9FjLf83rhyrnC491a3WaX0zunC/5Ty+LllbdrBILD+67Gz5h
	d2FdWKeKXDkXURvoWaPP2EzmXhyl7yCT8U0ThO1EO3pvTRawyLmJW4/nn0ZH4kNZhPFo6R5wfTr
	QrmpVIST5953hXdmvpCAkpI1NWXujzH0UJ9Uxh9cMNDuk380fq8W3r/fYHu2//Jx5JLJopHqVqQ
	4l6rNXJ2tnPjOP+ec9rJoHNlKimQlLrlERtIRpVwZ4zohS9PPCucl8cEIooD0cRDJbn/JKKLpMx
	74I1JASgIFbG9MNAf5Hzl/UZWBesgnQY58p8H67GXplzm0ghMKjNlnZr1eHa4ioJHAuaB+joN96
	yp0Mk8V4WyszUfPt96/QLX5mb2GReNk2oYWlH6h/aj2epXPDXjGzCtq/z6rRkAs7ixE7cMeC7QN
	1N8E6UcLpLRk0=
X-Received: by 2002:a17:90b:580f:b0:3b5:32db:117 with SMTP id 98e67ed59e1d1-3b9702dcb20mr263304a91.53.1797476751492;
        Wed, 16 Dec 2026 19:05:51 -0800 (PST)
X-Received: by 2002:a17:90b:580f:b0:3b5:32db:117 with SMTP id 98e67ed59e1d1-3b9702dcb20mr263278a91.53.1797476750903;
        Wed, 16 Dec 2026 19:05:50 -0800 (PST)
Received: from sdciot-sh02-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc2f8sm13429969a91.11.2026.12.16.19.05.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:05:50 -0800 (PST)
From: Wei Zhang <wei.zhang@oss.qualcomm.com>
To: jeff.johnson@oss.qualcomm.com
Cc: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org, wei.zhang@oss.qualcomm.com
Subject: [PATCH ath-current 1/2] wifi: ath11k: halt the radio when WoW resume fails
Date: Thu, 17 Dec 2026 11:05:37 +0800
Message-ID: <20261217030538.2426787-2-wei.zhang@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217030538.2426787-1-wei.zhang@oss.qualcomm.com>
References: <20261217030538.2426787-1-wei.zhang@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: Bes9uMwTXLCav4lD-O2sBgj12AerK1Zx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxMSBTYWx0ZWRfX8Mbb/XiJIQVQ
 cISM+kQvAfa4HEQcZTv09+xF0DDP5yn/C6vi9eYF1aUVtvXS+6MKGisyH0whrJB9YkKtU3aMl2e
 Ov9FufetbF0EjsnOcnIrU2b3nCNmD3M=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b235190 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=wAptwbiWHf1Wqvq_76sA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: Bes9uMwTXLCav4lD-O2sBgj12AerK1Zx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxMSBTYWx0ZWRfX5Z52xpUicuv2
 Ek+U18ytMVSnUlu+GInlUr/C09CYd9BvVnTlO/vzQNexI3ocUmaSu4yd+WgZfWCALycRjNp/f6h
 K2MwdYkS/zcn5x0WX2C8hhv1InN+QYPidfeUul9zrFJVuwH5dnEIE2nVFX1TDRjPr9mnOI6Ua4H
 exgELfK879laecwVxp0bqcAfvXB5k/L/s7SchEWBvktieoy8A4UAquOZBqKJvONJYYdc97Io93Q
 dou1AXmZr5GYZzaWIzbHyZIRczHoyd3xtnM47D4OYKBvmantLf9Z1RYGj8afAHZHWAV1uvjF+XI
 ua9Yv7DmbAWhvLNfMDdpgwc2Uh13dFwJpgpJVcxzBaIiBiJVfe7cOIpIfhZPueYDlo2bTGr2jOR
 cXZHzy4iuN91wtAu7uhbSTihNtnWcjoN1MdIozOI82+/zFjad9Es2TAtH0lOvRMq2laH6AYoR0c
 oKzE3Rs36Co1Ju4Ivzg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1011
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170011
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_190554_276984_F031E246 
X-CRM114-Status: GOOD (  16.27  )
X-Spam-Score: -2.8 (--)
X-BeenThere: ath11k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath11k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath11k/>
List-Post: <mailto:ath11k@lists.infradead.org>
List-Help: <mailto:ath11k-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/ath11k>,
 <mailto:ath11k-request@lists.infradead.org?subject=subscribe>
Sender: "ath11k" <ath11k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If the firmware goes into error state while the device is suspended with
WoW, ath11k_hif_resume() fails in ath11k_wow_op_resume():

  mhi mhi0: Did not enter M0 state, MHI state: M3, PM state: SYS ERROR Detect
  ath11k_pci 0000:01:00.0: failed to resume mhi: -5
  ath11k_pci 0000:01:00.0: firmware crashed: MHI_CB_EE_RDDM
  ath11k_pci 0000:01:00.0: failed to resume hif: -5

ath11k_wow_op_resume() then changes the state from ON to RESTARTING and
returns 1, so that mac80211 restarts the hardware. The firmware itself
is reloaded by the reset work queued on the RDDM notification, which
runs in parallel with the mac80211 resume path. Unlike the crash
recovery in ath11k_core_post_reconfigure_recovery(),
ath11k_wow_op_resume() does not call ath11k_core_halt() first, so the
stale host state of the old firmware instance is never torn down.

The vdevs, peers and arvifs of the old firmware instance are therefore
kept. When the interface is brought up again after the firmware is
reloaded, ath11k_mac_op_add_interface() clears an arvif that is still
linked in ar->arvifs and links it a second time, which corrupts the
list:

  list_add corruption. next->prev should be prev
  kernel BUG at lib/list_debug.c:29!
  Call trace:
   __list_add_valid_or_report+0x70/0xd0
   ath11k_mac_op_add_interface+0x368/0xa00 [ath11k]
   drv_add_interface+0x64/0x2b0 [mac80211]
   ieee80211_do_open+0x51c/0x6d8 [mac80211]
   ieee80211_open+0xb4/0xc8 [mac80211]

On this device, this panic is only reached once the IRQ imbalance fixed
by the next patch is gone, because until then the recovery already fails
at the HTT connect. Fixing the IRQ imbalance alone would expose it, so
this patch has to be applied first.

Call ath11k_core_halt() when changing the state, as the crash recovery
does.

Tested-on: QCA6698AQ hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1

Fixes: ba9177fcef21 ("ath11k: Add basic WoW functionalities")
Signed-off-by: Wei Zhang <wei.zhang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/wow.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath11k/wow.c b/drivers/net/wireless/ath/ath11k/wow.c
index d6c2725903cc..1cde779bb34d 100644
--- a/drivers/net/wireless/ath/ath11k/wow.c
+++ b/drivers/net/wireless/ath/ath11k/wow.c
@@ -837,6 +837,7 @@ int ath11k_wow_op_resume(struct ieee80211_hw *hw)
 		switch (ar->state) {
 		case ATH11K_STATE_ON:
 			ar->state = ATH11K_STATE_RESTARTING;
+			ath11k_core_halt(ar);
 			ret = 1;
 			break;
 		case ATH11K_STATE_OFF:
-- 
2.43.0


