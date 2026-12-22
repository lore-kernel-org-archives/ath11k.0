Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0976606A338
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 21:55:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cqU8ugPQ;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xBU4pB3n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0Fx26NMsr1mwEJVOfzn4jO+QftYMWncvoozn4UezbfQ=; b=cqU8ugPQ/FDN97
	DCrVsWplv1wFgGVNMs+S77+EjmAzzjYmOyyULN3Bo5i7/j/O1d8EtG0Ll6G4YcJ8PPd+XKcMFLMZw
	KrWluLTwMusv+/LmlSQLA7nloapUfQQzlCfrGIZlmdoU6IhOrQWdsvRmfGiPuJawpzlqGvcRpKfMt
	wKDGOuelzpy0qlf+gKxAMsitt1CBP7VkvUCA+hfLqErOU7jwSxi9HijBxuewrF/ONw+7pWpx1rE8Y
	tFQXwDxedM85eKzwWvKgXx9JQqCceOVnQQVy0+5XBG1h9NN++cGTquGIr0yToKlTgwiHRE49FrSki
	doT3H+DAicq8qfb2QVnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7pC-0000000BenW-2aqB;
	Tue, 22 Dec 2026 21:55:14 +0000
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7p9-0000000Bej8-3bsM
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 21:55:13 +0000
Received: by mail-ed1-x52d.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso1452850a12.1
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 13:55:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976510; x=1798581310; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Fx26NMsr1mwEJVOfzn4jO+QftYMWncvoozn4UezbfQ=;
        b=xBU4pB3n8u60oM5TMygWvcXlLA7VtBZw3Jl2S4+uCTzaK4jByL7TBQNBFZolXD5OLo
         PTK8LB9puQ6iv3NjuY9yxpfboz+CYqSxVD2NT/RP4saffQMigAJW6+98xxOsDX2T1E/T
         t2LbZgi3c8PydqfFBpMtNL/IjWxYIzyDMbbtU7E8OzBSYCfyuEr/O69LM4+FHZrhKh9o
         av0mcrDVRO4dK2NmlPRSUxGHgo5So+MG0lKrNV6qHN25yA4XV30FgjGDbBvNQnSV/BET
         3oRhnQ9nUGD1ho4Ku71C9bb4vwLDq9VSqs07aaRuQBP0/u9Kj36VS10fy4h6U9I4KeGb
         btww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976510; x=1798581310;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Fx26NMsr1mwEJVOfzn4jO+QftYMWncvoozn4UezbfQ=;
        b=0hp/2XA5PXSiDdPj3yhMw7UNJr9/ttbxMbiLvlG72I0iNsxt7QHQNkUawmEpCoaAQx
         DrIoGJ5O81lnSKjtMYJXpfrBAOxeEdu1ImDQLYABv3O6ur/SV2L49d/zIri/Cg6CUMhO
         8uOV1DnDBReeSrtYlek8DIhmBLG2V83DntFRloxbBemQbt+S+e0/8eumJ3+rTwIlWoug
         SV4m8EM9O0qolfT7JC9GxgTMFmnuhbUJV1GoCA0EvYJrOxip0uTGDPlUqWzOpyd5AMsn
         hyjJzav9yJzVNmrykg6SBbGrQVOMCTK2MPnc/Dk/UxxBbpAfMReD15R2vQTYmdDIflOl
         S+xA==
X-Gm-Message-State: AB4q+uEZaPaR2bfr6+TaAykpD8smq9H2Vsb4ZzetsN7wxR9CNLvwv08C
	IgdI7z+HriMb1j82kPzyctPo+UU1OHu2+AmDCDCJ/bjJBiUc2ehzq42kjBFMbIsE2Q==
X-Gm-Gg: AZFdTZfOWwI9Dfbbz273UY9TqKGVRoYHhnI6U6vt580Es0UtNua60NiJ9tYdXJlwgmu
	vHpZUOThHdaLXTQYycR5VyV0YDsZmEpVylrDKsTmsen6f2eqVCSadkTBS9GDzX1Kq9MjOiQDunO
	AQQHSPsmgmIP6z5+wyz3FWrEXynvTIyV1s1yQIHdGblO+N2BN4yiRcWGQ4JQ5CI4ObBC8Hiip+Q
	BHHM+Mnb4oueyew8dGP1Hp3rcJo5mdB9mJkCyq+Z3tNe92KZ6tp+cOCOj6mAg/w06iRBXGFd46t
	ZbhEibIWT1hVcliP7x4W/pF/FHRI9gnG9JrMkAdrmPaW0iWbxDL0VzZzMwnF0JSzvgwLDaLTaxv
	hBo6wkxggHDdzbdrGqkbIk1OXph0LeMrBsKptoGDrX++OY+RexcoEHLA2u8p6b6RKxMg8tdKbNF
	NoA5r7BiDSpC96oE6qf/oszUBWTG1YRpSGmJX2gFAhSBCCMWOre6AoVjCMzfwG/AP3xCiKYxihA
	eWw03bIEPtfzkfsFKmgA96R8T6t2/PseJej/e8nlKc5SnvlEqnHaoJuBegxoqt/Fitbh7W8Giuk
	3fvmCzfqrsn6XWIWzsz4n0Lu7Z3sYWRbAnff0UzvQSFFvTjNgLYigpb1M+XeW0/laKAWYW0QnBG
	O1Yov5sWY0FlxGzlhSV5FD/j5zSz0Lr3P2qw7ygFR/wGFVugPk6Iumh0t1qh93rHRQwQ6AkgTKj
	acOy2xNaPqb+OJSqLjsXZIiGIsLO7NuNgzluDBvtB2/FFJnwRFXgKc3ieV4RAzS7YDIoeL4WTlV
	oRZJrLLIebqiWseISzqWUSzGQJYxPnIApCkJ0C67iW0cevfTkFmqSng/D6/pM9bryg/OS72SGlI
	GgDAXFjYr/rLZM17DcBfwMRwkiJNPjo=
X-Received: by 2002:a05:6402:2353:b0:6c3:4ef2:dade with SMTP id 4fb4d7f45d1cf-6d2ff5e4c51mr2045269a12.13.1797976509873;
        Tue, 22 Dec 2026 13:55:09 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:09 -0800 (PST)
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
Subject: [PATCH ath-next v5 05/15] wifi: ath11k: hold back WMI commands while the firmware restarts
Date: Tue, 22 Dec 2026 22:54:47 +0100
Message-ID: <20261222215457.2646267-6-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222215457.2646267-1-julius@bairaktaris.de>
References: <20261222215457.2646267-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_135511_934458_F131DDA4 
X-CRM114-Status: GOOD (  17.27  )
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

ath11k_core_restart() brings the firmware up outside mac80211's restart,
so cfg80211 operations keep sending WMI commands while the HTC services
reconnect and before the firmware reports ready. These commands crash
the restarting firmware again, and recovery then fails on the unified
ready timeout:

  ath11k c000000.wifi: failed to receive wmi unified ready event: -110
  ath11k c000000.wifi: failed to reconfigure driver on crash recovery

With iw setting the RTS threshold in a loop from the moment the firmware
stops, the firmware crashed 15, 15 and 11 times on three triggers
before recovery succeeded. With this patch it crashed once per trigger
(5 of 5).

Return -ESHUTDOWN for commands from outside the restart worker while
ATH11K_FLAG_RECOVERY is set. mac80211 replays the configuration when the
driver restarts the hardware. Test the flag on every try of the send
loop, not only on entry: a command that already waits for a WMI credit
or a CE descriptor when the firmware crashes would otherwise be sent once
the restart worker's own commands free one. Wake the waiters for CE
descriptors in ath11k_core_pre_reconfigure_recovery(), as it already
does for credits, so they return when the recovery starts.

On targets that do not restart the firmware after the cold boot
calibration, the QMI FW_READY handler clears the flag also during a
recovery, while the restart worker is still bringing the firmware up.
Clear it there only on the first boot.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Tested-by: Christopher Griffin <christophergriffin05@gmail.com> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c |  2 ++
 drivers/net/wireless/ath/ath11k/qmi.c  |  2 +-
 drivers/net/wireless/ath/ath11k/wmi.c  | 21 +++++++++++++++++++--
 3 files changed, 22 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 844199edda2d2..d5212895ab924 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2464,6 +2464,8 @@ void ath11k_core_pre_reconfigure_recovery(struct ath11k_base *ab)
 	}
 
 	wake_up(&ab->wmi_ab.tx_credits_wq);
+	for (i = 0; i < ARRAY_SIZE(ab->wmi_ab.wmi); i++)
+		wake_up(&ab->wmi_ab.wmi[i].tx_ce_desc_wq);
 	wake_up(&ab->peer_mapping_wq);
 
 	reinit_completion(&ab->driver_recovery);
diff --git a/drivers/net/wireless/ath/ath11k/qmi.c b/drivers/net/wireless/ath/ath11k/qmi.c
index a176e6498ec92..aee32aec8732b 100644
--- a/drivers/net/wireless/ath/ath11k/qmi.c
+++ b/drivers/net/wireless/ath/ath11k/qmi.c
@@ -3291,10 +3291,10 @@ static void ath11k_qmi_driver_event_work(struct work_struct *work)
 			if (ab->hw_params.cbcal_restart_fw)
 				break;
 
-			clear_bit(ATH11K_FLAG_RECOVERY, &ab->dev_flags);
 			if (!test_bit(ATH11K_FLAG_REGISTERED, &ab->dev_flags)) {
 				clear_bit(ATH11K_FLAG_CRASH_FLUSH,
 					  &ab->dev_flags);
+				clear_bit(ATH11K_FLAG_RECOVERY, &ab->dev_flags);
 				ret = ath11k_core_qmi_firmware_ready(ab);
 				if (ret) {
 					set_bit(ATH11K_FLAG_QMI_FAIL, &ab->dev_flags);
diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 5f2412982229d..82b8481ba8186 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -303,6 +303,17 @@ static int ath11k_wmi_cmd_send_nowait(struct ath11k_pdev_wmi *wmi, struct sk_buf
 	return ret;
 }
 
+/*
+ * While the firmware restarts, only the restart work talks to it.
+ * Tested on every try, so that a sender which already waits for a
+ * credit or a CE descriptor when the firmware crashes is held back too.
+ */
+static bool ath11k_wmi_cmd_held_back(struct ath11k_base *ab)
+{
+	return test_bit(ATH11K_FLAG_RECOVERY, &ab->dev_flags) &&
+	       current_work() != &ab->restart_work;
+}
+
 int ath11k_wmi_cmd_send(struct ath11k_pdev_wmi *wmi, struct sk_buff *skb,
 			u32 cmd_id)
 {
@@ -314,7 +325,10 @@ int ath11k_wmi_cmd_send(struct ath11k_pdev_wmi *wmi, struct sk_buff *skb,
 
 	if (ab->hw_params.credit_flow) {
 		wait_event_timeout(wmi_ab->tx_credits_wq, ({
-			ret = ath11k_wmi_cmd_send_nowait(wmi, skb, cmd_id);
+			if (ath11k_wmi_cmd_held_back(ab))
+				ret = -ESHUTDOWN;
+			else
+				ret = ath11k_wmi_cmd_send_nowait(wmi, skb, cmd_id);
 
 			if (ret && test_bit(ATH11K_FLAG_CRASH_FLUSH,
 					    &wmi_ab->ab->dev_flags))
@@ -324,7 +338,10 @@ int ath11k_wmi_cmd_send(struct ath11k_pdev_wmi *wmi, struct sk_buff *skb,
 			}), WMI_SEND_TIMEOUT_HZ);
 	} else {
 		wait_event_timeout(wmi->tx_ce_desc_wq, ({
-			ret = ath11k_wmi_cmd_send_nowait(wmi, skb, cmd_id);
+			if (ath11k_wmi_cmd_held_back(ab))
+				ret = -ESHUTDOWN;
+			else
+				ret = ath11k_wmi_cmd_send_nowait(wmi, skb, cmd_id);
 
 			if (ret && test_bit(ATH11K_FLAG_CRASH_FLUSH,
 					    &wmi_ab->ab->dev_flags))
-- 
2.53.0


