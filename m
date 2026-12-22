Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D130606A337
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 21:55:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ge/TkvH5;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=t52jzaOu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DQX5RMOsB1qddsCAlmqu7ORHT1fFebAmJQ5/LSsYEGk=; b=ge/TkvH5jgWTqJ
	aWDvUc+E7YaRKR89t1pkJkWbnkRZnfZ+uApu3WinVqofiZvbQLU/EpdFBOfDNUtGcrLSw98RFMOE9
	9fRMpZ/CnZW1wWA2Jwvatt3VWlF6mGX0/r6WJ0qYcz5CrAurkzMBHhpdEXZhjpTgmGV3452UNiBl/
	h5Wmaxc1b9mAKYQ6pVg8KhSI1EmkyCJf4tQBLT6V3zGNMtoNMEDqDyuS65pZO2cgDKjFcWJhYY52Q
	ycBubXvxHM0hg2Y0FAb0NMvwBxtHQB2jZonwOoT1nzi4V4HUYKu1LMVxqBBRDsimgTTKUb4p9A5jt
	OTuoQzt2EBR/WP0mZPNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7pi-0000000BfRi-4BzJ;
	Tue, 22 Dec 2026 21:55:47 +0000
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7pT-0000000Bf6K-2BPe
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 21:55:45 +0000
Received: by mail-ed1-x534.google.com with SMTP id 4fb4d7f45d1cf-6c8e6b96538so1340681a12.2
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 13:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976530; x=1798581330; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DQX5RMOsB1qddsCAlmqu7ORHT1fFebAmJQ5/LSsYEGk=;
        b=t52jzaOuhj9dgoJDpHoPjGNMnhnlnTf+EKFEcTMFLo//+NzX8gy51H7UxPaJ0t4dgc
         m14K/0IdU5lCD8oC1eLC6saXg3OdsfSLOb8+Vv30NTdcCpvpEUA1YI8vzJ7gFGA8u3BQ
         DM+BNXcQzDa6nT+oLQrdCOhoNsyG5SycDP8QgTLa2O+G3BPqbnflB7Y6aGOKzgKT2yor
         L0raQEjrYpHxlKS4beLmGdldFWqOR6rECl0ENgR1Z9WExLyfIlWcEMZuejFFzSEPHoz0
         14r6pALBKH4m9fjMouaGST9oP6iVNn3XheocIHxZkXGmlE1FllAFv7dMChgepdnPstsy
         R85g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976530; x=1798581330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DQX5RMOsB1qddsCAlmqu7ORHT1fFebAmJQ5/LSsYEGk=;
        b=aBg3yUMhPu5isLxdVQTkydAcMZNFuZObmOm7NY2G/9uXfXYuWSuB0RXd6nIhOSAxdM
         IqaHngNcdUDgkiouNAVnFxfTSBoJt5fXrkAdXdKGAsbyN/EwnvjUhdeOH4RO4jXmQNk5
         bdpPEk6vCdss1iyr6/40qiZj8kFlsDnF8oNFIaHEu8G8J93iWJJvF2LdoWxTU4GX001r
         of+8ydjZz7RwC0CsjUec0iLPA+cpNyMJGXMxRc8EfYYo3RM/LrUSa2Ohlx/ihFedjPf1
         zHUVVUM1twsGls8mCikzqx89Y8+4/Sanp2aISugzAN7uvnK8Vhui5q8MwxUgHG+LkT9O
         9xVg==
X-Gm-Message-State: AB4q+uEcv+h+tiC+D5vhG6//nnpog6+Tcnzi7loDFtSiNtoXMfqplZpQ
	bXBSlyhCph5vMu+YXzLOn3ZpHvO7J3X04UDgLnFP8YdBQENwsOdDzHT05iuMUZGODQ==
X-Gm-Gg: AZFdTZdy11SZ0wRdvxeyqVeTJ6G8KsxiyK0ZCxRDURHjf2oUkO2iNus9QR2qxwD2H9G
	rvDhDArp5n0QqfpXbNcAZKk+cH0HhpD03ZZta01WtjrYRBZWgBUeZj4WVygSYrrhsaQJ16LWhYb
	FvfFAn3xkpXFB0GNsa6RTgF1Db/bOIaZTQlTYifj4fCDRbIcDjtMgZuufdQqtL1j0xTkMSxcFUG
	MSPHBDyKzcUWg0lYyn8nvPlpoT4IUhmKpFwoEhrPZTIkXWhfj3LTU2hm9d57N8GWwvrFyGr9n51
	8lL5Eq1UpFI37r3DilEaM5FYVhhgTmdj8xxp/XtUzTvjdL+Odul9bmR8LUCwF3bhQxc/0hPPl6a
	lysPvmx3yYzBy7cW2aIcqXSF2mjlLwg58VUnG//Axa8VNyrRWAtj7qOHyypIxrsDaHbdxvXBwMF
	MSSFgj4INo7t/NQx37pk063yaSUgE7ufSUhyqwO6lOyH/rp0h0wtl9sVK3Q7ITlIm2kfEMTYgub
	ZQSGeHyhF7N1zdYdB+bQmtJh8Ib4FFjr9uH2EwXjPSpNU++QpZycUD7n3ZhvB72T+ZJ512/L3nk
	plOYhJIX9Isk5PnQ6G+aUL2OBi+V4BCvHwq+8Z3hEYC57Vnq/4zZd1gzeymRlAfasomqnzDTM9D
	2WLW61zDhfwXSEOnMH9ixQINBtprxr/7XrDJKqMs7gZzb2adI4qo94WZE5IFZypVi4nRIZABgkt
	33o9Qv1kMlpqhIbgzDB4NIJN5tjWvuHXu5lGpLWW5kPPTbFurR5w8K4zZm1TWRk68AV+56VkDdi
	Sk/Htk8uIIBkj7Oo0jTR5XvYpledd38Ea65NpvxsR46O72xwzpjD12NaBs+KXIpmfH6V1tlhK3C
	wgHqJ0HmCs3Gks2PXuC17tC85XyC4WI=
X-Received: by 2002:a05:6402:c51f:20b0:6c8:e6b9:643f with SMTP id 4fb4d7f45d1cf-6d2fcc6147bmr1436825a12.3.1797976529531;
        Tue, 22 Dec 2026 13:55:29 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:28 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH ath-next v5 15/15] wifi: ath11k: stop the work of the old firmware before a reset
Date: Tue, 22 Dec 2026 22:54:57 +0100
Message-ID: <20261222215457.2646267-16-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222215457.2646267-1-julius@bairaktaris.de>
References: <20261222215457.2646267-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_135531_602415_8C91C3B0 
X-CRM114-Status: GOOD (  18.15  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_core_reset() powers the device down and up from reset_work on
workqueue_aux. The restart work of an earlier firmware crash, on
ab->workqueue, can still be running then, waiting up to
ATH11K_QMI_WLANFW_TIMEOUT_MS for a QMI response or for a WMI event of
the firmware that the reset takes down, and nothing ends those waits or
cancels the work. Once the firmware started by the power cycle
registers its QMI server, the client points at it, and the old restart
work sends its requests to that firmware ahead of the firmware's own
start sequence. The same goes for QMI events of the old firmware still
queued for the QMI event work.

Before the power down, call ath11k_core_firmware_going_down(), which
ends those waits, drops the old firmware's QMI events and waits for the
restart work and the QMI event work, as the AHB SSR notifier does
before remoteproc stops the firmware. After it, start the QMI client
for the next firmware with ath11k_qmi_firmware_went_down(). On AHB the
SSR notifier makes the same two calls within ath11k_hif_power_down(),
and of each pair only the first has an effect.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: 13da397f884d ("ath11k: add support for device recovery for QCA6390/WCN6855")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 9b04d4054b348..c97d6a2afe106 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2507,14 +2507,15 @@ long ath11k_core_wait_for_fw(struct ath11k_base *ab, struct completion *done,
  * ath11k_core_firmware_going_down() - stop using a firmware that goes down
  * @ab: device
  *
- * Called by the bus before the firmware and the hardware it runs on are taken
- * down, while the hardware is still accessible. Every wait of the firmware
- * start sequence ends with -ESHUTDOWN, no WMI command is sent, and the
- * function returns once the restart work and the QMI event work have
- * finished, so neither of them accesses the hardware afterwards or talks to
- * the next firmware. QMI events other than a server exit are dropped until
- * the client started by ath11k_qmi_firmware_went_down() finds the server of
- * the next firmware, which clears ATH11K_FLAG_FW_DOWN.
+ * Called by the bus, or by ath11k_core_reset(), before the firmware and the
+ * hardware it runs on are taken down, while the hardware is still
+ * accessible. Every wait of the firmware start sequence ends with
+ * -ESHUTDOWN, no WMI command is sent, and the function returns once the
+ * restart work and the QMI event work have finished, so neither of them
+ * accesses the hardware afterwards or talks to the next firmware. QMI
+ * events other than a server exit are dropped until the client started by
+ * ath11k_qmi_firmware_went_down() finds the server of the next firmware,
+ * which clears ATH11K_FLAG_FW_DOWN.
  *
  * Context: process context, not from the restart work or the QMI event work.
  */
@@ -2672,7 +2673,15 @@ static void ath11k_core_reset(struct work_struct *work)
 	time_left = wait_for_completion_timeout(&ab->recovery_start,
 						ATH11K_RECOVER_START_TIMEOUT_HZ);
 
+	/*
+	 * A restart work or QMI event of the firmware before the reset must
+	 * not talk to the firmware that the power cycle starts. On AHB the
+	 * SSR notifier does the same from within the power down, and the
+	 * second call of each does nothing more.
+	 */
+	ath11k_core_firmware_going_down(ab);
 	ath11k_hif_power_down(ab, false);
+	ath11k_qmi_firmware_went_down(ab);
 	ath11k_hif_power_up(ab);
 
 	ath11k_dbg(ab, ATH11K_DBG_BOOT, "reset started\n");
-- 
2.53.0


