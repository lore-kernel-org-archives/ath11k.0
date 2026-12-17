Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 755A1606A334
	for <ath11k@archiver.kernel.org>; Thu, 17 Dec 2026 14:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dB7pA6XO;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=iWtIANYL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IZMzX9Xd6DFXN4xOZRHR4Pmt1i44texyRPgrSUrT55k=; b=dB7pA6XOxYybPELtAoatncVDkB
	HF1NEp+iYMbOSHDQWQhcoshsYz2RfvgYR0EHZyAT3YsgUAoblfdeVEZu1NljPh0bSNy13TISMc5nq
	vCRBPtSANvKASOMknHYMuirx+WVByx7A02GigKkdyw/pVemrAtTgB5abIzcctEq0d2i2KRDDfKGwu
	b7MoyPrP2eth6jvYNErBQg7WuuS2dQ7r+z5DJiomrZE981HUACOhzonW/YAMIjnDOAxQLdeJLaO2L
	RsgBUOH7skEycLxU9R+pKDKrYJbUeu6gGVaPVuB0JqgGr7gn7QqLxwaFDlbZyQNzdRQ+7gO64OtJT
	eK9WGD+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCpI-0000000H7k3-41X4;
	Thu, 17 Dec 2026 14:51:24 +0000
Received: from mail.simonwunderlich.de ([23.88.38.48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCpD-0000000H7fF-1N0T;
	Thu, 17 Dec 2026 14:51:21 +0000
Received: by mail.simonwunderlich.de (Postfix) id 48709FA039;
	Thu, 17 Dec 2026 15:51:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1797519073;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=IZMzX9Xd6DFXN4xOZRHR4Pmt1i44texyRPgrSUrT55k=;
	b=iWtIANYL43r1cwHCpIrBEg8hK9gc1XEe+AOKHzzq6TqLRCtlelM+dvgxECHAra2qIRxoaN
	Ng1vVzv+HFIFIBm2E2Q1rinuUPqapvoeS03La53F0j4TtWc7x5iFRYXM2iBEInUs0PKq/7
	U45nIXWbvnBYV3LlzgxbOwSAKNOrB7RmYm8iTAldiNArdp/qDTklvqVE5UHK+ZfZ25hFLl
	2Ns8/EK+taakV4NTYXnV+06skntrqhT2uKzgFrDkJfNDgQpOO6MHq6XREIsTtYV6kqNCIQ
	V4Z37VpaZujWw/9qun2SEyMNVsny6Sh9o7/qNVVV+h21YeYuI9yhf6Oojd0vEw==
From: Benjamin Koerner <bk@simonwunderlich.de>
Subject: [PATCH mt76-next v3 0/2] wifi: mt76: mt7996: spectrum scan / IQ
 capture support
Date: Thu, 17 Dec 2026 15:50:20 +0100
Message-Id: <20261217-spectrum-scan-v3-0-b34bea961cd2@simonwunderlich.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAKz2I2sC/22OzY7CMAyEXwXljFHtlvBz4j0QhyY126xoWsVtA
 aG+O0m4rNAeZ8bzjV9KODgWdVy9VODZiet9FOV6pWxb+x8G10StqCCNWBDIwHYMUwdiaw/VgYj
 3pjSHq1axMwS+ukfmnVU37jR4fozq8olkMr+xnXjp2NTCYELtbZusdJ7s1snYh2d+acZMyutUV
 F/rMwJCY7BEKtla3p7Edb2/T77hcHO23TSct2f6g0H8xhAUsIsZ231Vac3/YpZleQMHv/2vLgE
 AAA==
X-Change-ID: 20261102-spectrum-scan-4922e8b3b9f6
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jeff Johnson <jjohnson@kernel.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>, 
 Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 ath10k@lists.infradead.org, ath11k@lists.infradead.org, 
 sw@simonwunderlich.de, se@simonwunderlich.de, 
 Benjamin Koerner <bk@simonwunderlich.de>, 
 Harshal Gohel <hg@simonwunderlich.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797519058; l=4704;
 i=bk@simonwunderlich.de; s=20261103; h=from:subject:message-id;
 bh=TjHOF6Ryg27ck1ZBry93eez+CPDoxrW/9JwAFl7T3gc=;
 b=apQJQxyi+UGL0bY/Qq9W/XWSrJGmuX40p6Sqxmb2GRnzsvUWi0LAdEGCB6RHIwk/1HgKeFZHL
 xcG0V4IA3P3C9pMgnyrrvnot9shLPPYJv6DSDym91/RXqmvlG8k++bv
X-Developer-Key: i=bk@simonwunderlich.de; a=ed25519;
 pk=Dd/DPZ82OeVumY2cEyhZKmp8gPSUlDQq4ZNsviCZcss=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_065119_564169_B112AF28 
X-CRM114-Status: GOOD (  18.01  )
X-Spam-Score: -2.1 (--)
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The firmware for mt7996 wifi chips can capture baseband IQ samples using
the SPECTRUM UNI command (0x30). The mt7996 driver doesn't make use of
it yet.

Similar information is exported by ath wlan driver family through their
spectral scan feature. Unlike mt7996, the ath firmware doesn't provide
IQ samples but already the result of an FFT.

The first patch makes the TLV-based format for spectrum capture data
reusable by moving it to a separate header file.

This patch has been compile-tested: Comparing all object files inside
drivers/net/wireless/ath with ./scripts/objdiff before and after this
patch shows no changes.

The second patch then implements the spectrum scan / IQ capture feature
for mt7996 (reusing the TLV-based format originating from ath). This
feature is exposed via debugfs.

This patch has been tested on a board using the MT7988A SoC and MT7996
Wi-Fi chip with a recent OpenWrt kernel (backporting took place as
necessary). However, the patch should just work fine in the normal
kernel tree.

The captured data are raw I/Q values. To get actual spectrum data, an
FFT can be performed in userspace. For that purpose, FFT_eval is updated
alongside this series' development at
https://github.com/simonwunderlich/FFT_eval/pull/25.

As this is my first patch submission to the Linux kernel, I am very
glad for any feedback in order to improve this patch.

Thank you very much for all feedback so far!

---
Changes in v3:
- Remove `RFC` prefix.
- Fix `#include`s and include guards in first patch.
- Explain affected ath drivers have been compile-tested.
- Fix erroneous bounds checking when copying samples.
- Send MCU commands as MT76_MCU_CMD_READ as they don't alter firmware
  state.
- Synchronize relay reset by locking the inode.
- Fix other warnings from Sashiko.
- Link to v2: https://patch.msgid.link/20261211-spectrum-scan-v2-0-7026ec84466e@simonwunderlich.de

Changes in v2:
- Share TLV definitions with ath spectral scan.
- Set gain dB value (according to list of possible dB values) instead of
  using names `auto`/`high`/`mid`/`low`. Also make `auto` gain
  inaccessible as there is no way to know the real gain dB value which
  makes the captured data impossible to accurately evaluate.
- Allocate buffer for capture header and data. Emit whole capture
  including header and data using singular relay_write().
- Fix varous warnings by Sashiko. Notably, don't stop on MT76_RESET
  which fixes capture randomly stopping while running an iw scan.
- Link to v1: https://patch.msgid.link/20261204-spectrum-scan-v1-1-db13123ecce5@simonwunderlich.de

To: Jeff Johnson <jjohnson@kernel.org>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
To: Toke Høiland-Jørgensen <toke@toke.dk>
To: Johannes Berg <johannes@sipsolutions.net>
To: Felix Fietkau <nbd@nbd.name>
To: Lorenzo Bianconi <lorenzo@kernel.org>
To: Ryder Lee <ryder.lee@mediatek.com>
To: Shayne Chen <shayne.chen@mediatek.com>
To: Sean Wang <sean.wang@mediatek.com>
To: Matthias Brugger <matthias.bgg@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-kernel@vger.kernel.org
Cc: linux-wireless@vger.kernel.org
Cc: ath10k@lists.infradead.org
Cc: ath11k@lists.infradead.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org

---
Benjamin Koerner (2):
      wifi: make ath spectrum capture format reusable
      wifi: mt76: mt7996: implement spectrum scan / IQ capture support

 MAINTAINERS                                        |   2 +
 drivers/net/wireless/ath/ath10k/spectral.c         |   4 +-
 drivers/net/wireless/ath/ath11k/spectral.c         |   4 +-
 drivers/net/wireless/ath/ath9k/common-spectral.c   |  14 +-
 drivers/net/wireless/ath/ath9k/debug.h             |   2 +-
 drivers/net/wireless/ath/spectral_common.h         |  31 +-
 .../net/wireless/mediatek/mt76/mt76_connac_mcu.h   |   2 +
 drivers/net/wireless/mediatek/mt76/mt7996/Makefile |   2 +-
 drivers/net/wireless/mediatek/mt76/mt7996/init.c   |   4 +
 drivers/net/wireless/mediatek/mt76/mt7996/mcu.c    | 358 +++++++++++
 drivers/net/wireless/mediatek/mt76/mt7996/mcu.h    |  96 +++
 drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h | 119 ++++
 .../net/wireless/mediatek/mt76/mt7996/spectrum.c   | 684 +++++++++++++++++++++
 .../net/wireless/mediatek/mt76/mt7996/spectrum.h   |  76 +++
 include/net/spectrum.h                             |  31 +
 15 files changed, 1391 insertions(+), 38 deletions(-)
---
base-commit: 5b05cc15b1f4ca4dd7f0da47e94cc44f897455a5
change-id: 20261102-spectrum-scan-4922e8b3b9f6

Best regards,
--  
Benjamin Koerner <bk@simonwunderlich.de>


