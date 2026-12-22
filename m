Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21BAC606A334
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 21:55:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VNkXNOvY;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=a/AVMb06
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6xHzvgdeCDNpsoY9EHNpaiWQUrH0RucSX8Y/9QvPZdg=; b=VNkXNOvYqJ8UJ+
	NAXwpfKegi0DRyQOHWRmWgdw5WdbuB7SxfuRMvMSEeUNxFIZDiK1BGwI+WHWEZYjE3/lGv1XQteVS
	tAZAWI+m/Vlxqn7eBreb9L2ntbqhaQeF+qe0iJjJs2ffOBCEuCXhd5APpNepQja3gaClyEo+6R25H
	qizM0rGOakiFq1hUPyIpXLR6h8G2HEC29XUKbR70xnZaR0raNv2kMSCU28kG+mO6Ds/NBn7CT7SbT
	mz93iCJi2DICUTyHOci+0FmhQGGaN2/nDepel7caNZEh0SzsjBct6p2oAiW/ube7PF/E7HdJAj3ef
	q3h/RZLm/77OSocqHISw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7pf-0000000BfNf-3EYE;
	Tue, 22 Dec 2026 21:55:43 +0000
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7pQ-0000000Bf3q-2bma
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 21:55:42 +0000
Received: by mail-ed1-x536.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so1403957a12.2
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 13:55:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976527; x=1798581327; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6xHzvgdeCDNpsoY9EHNpaiWQUrH0RucSX8Y/9QvPZdg=;
        b=a/AVMb06sUoe9dB0vNL6+Blps8UJJGEPBMB06fLKwppjcz59L6loSOYyhOSO8b+1n2
         rmOIAa13lD9uBC04KJxRJsyqHID5D9kminfzYGyGbq3nbPXeGgrgkb1mitN0Gok4CkS+
         l6SKz6TA8b8cBiGdW6x2Tw2bg3CrbgznoIfUQRx7pFYcgGfLjN6S2/3nHxFSGE0M1D49
         sX0nCaA3eK/4eRKkp3J6za8gFeo8bvDcMeJ6Qi0uTe7EgorB7j9pQziDnMXQrx0tRqhk
         CNwVLRHE5aZ57IkyxFnaEG6MaSGY3tYZXfcM9pEgvd6sTuHNlSOHcPjtiXCb5s9ALoph
         rfYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976527; x=1798581327;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6xHzvgdeCDNpsoY9EHNpaiWQUrH0RucSX8Y/9QvPZdg=;
        b=yVNA+Xt8GybYQlRJve1T8aLpuxzTalvCqhbQr3MpOXgCOA+uKiNxlk8ZKLjbsOLCAY
         YE5beJhqtySehEtPGENP5u7Cu3/GxEDzddYfHi96a67otwwF6UrXjNaMMLa9GwS6I1dL
         oHarbDuS+IIa/lO5Vc0UMuL6pk6kTAT7eOLBk6xwK0VIi4dJUqt7zGKb7q6wrWQw9ar7
         CxveAPlu+ReXxzRX71pDNexuMUBVPSavnlbWtBKPzEUlk/biaqBQVIuW1/E0S3bFB4u/
         z2LTelWu59Fi59wq2Ppk0IuKHdaUPWjb/QmNWlGxtxFivT91ooQ35fLp1ErjNe3xFIoD
         L/ng==
X-Gm-Message-State: AB4q+uHLdOxeu2ZL4w8cIYLhGd0zriACfF5QUjEN2LnWYKerSbUU+v3b
	snKZMSVukgTTN79z8jlCDLjIMvPJgKA/xSN4h2EoihNujzVnBxfYg1orr2zWt6c7vA==
X-Gm-Gg: AZFdTZcEOozQ1H73GP342zIWbdMA+JgqMKseUlM7aEWAu1u+vDszpLl6vipor+sLREW
	Ztl1eW/yP/hPP3zZY1aDnDRWB1IDsBbTDVhifff1m36+at6/H/bZeuvG7qMoO+Gcbiz3wAFi7UP
	1lBDW7zGVUH99a50XXv4XaXjlFhk5I1/odnTXXtz3URaF2uYc5wzTdLccLxDlzOe7jS78En7jzJ
	/++n41W+z3iFcmBFPuLYuB8SSiwK9xcoE45+V9bN+KyMi8q2wpWp9ngIYgkBd4H4ttkt+wH6MJG
	IKxjG6ZgW95vw6//RWI4y2eFW8rX/QXlySC69xfP5ftE0kIx/P6i5kyYf9NaM9AYv8Xm1ZKoDXY
	mH4BJFFTAA1R/S5V6p7THY41MiDocXwQbkAonA6ny1s7DGFb4upej/GuhpgPr925sUgM7DXZWk/
	Bb918gHF1FpF2uVQWqlkRBL4Xidr/h01MqSoP7kBvr7kC1JaD7hgv07auwKB7YanuC4cvj5KO1d
	Ka6RO3ussxn+7v9BUKs34OoolKmvqnHrg2Um3i1Lo7X/Fv8hBbk0T4mFxr64/DjqVPqGv9m1ruh
	+YD0PZrpddtPHHaqTwXz2j1eOgJfOrwN4QnypkZI5kUSZvMn7z5SkAfuYXaNKFnzNiqnw7Fcov1
	F8GDFa2aVdwBVvazLHZ2PHJRNnlVaQhr2RV2l8b5QoGkxXbfIRTN1NPQdZjUOvC+i2Sv9WgSYVD
	uQivOOj6ekiIr5buBS7CuNNdyn7FXPYRb4xyGSSF7fSIXdx/l4TVzgYjW5USkqSsHUcf6aLRoHJ
	4Benydy/D5A9FkRXo3LUc6i4j/ccpf7d2IBrdvnydvjeljss21qvykB5T1aVoIJPin9mf+hDW7Y
	kiJAynQYC4CmcmmaTL+0TO8C+y5iWZo=
X-Received: by 2002:a05:6402:548b:b0:6d1:920:8144 with SMTP id 4fb4d7f45d1cf-6d2ffda2e79mr1905029a12.30.1797976526968;
        Tue, 22 Dec 2026 13:55:26 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:26 -0800 (PST)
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
Subject: [PATCH ath-next v5 14/15] wifi: ath11k: send the throttle state when a radio starts
Date: Tue, 22 Dec 2026 22:54:56 +0100
Message-ID: <20261222215457.2646267-15-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222215457.2646267-1-julius@bairaktaris.de>
References: <20261222215457.2646267-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_135529_408003_3DD6D7EE 
X-CRM114-Status: GOOD (  15.44  )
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

ath11k_thermal_set_cur_throttle_state() stores the throttle state the
cooling device asks for, but ath11k_thermal_set_throttling() sends it
to the firmware only while the radio is in ATH11K_STATE_ON and returns
0 otherwise, so a state set while the radio is off is stored and never
sent. After a firmware crash the restarted firmware starts without the
thermal mitigation parameters, and nothing sends the stored state again
either. In both cases get_cur_state() reports a throttle the firmware
does not apply, and the thermal framework sees no reason to set it
again.

Send the stored state from ath11k_mac_op_start(), which runs when the
radio comes up and again when mac80211 restarts the hardware after a
firmware crash, as ath10k_start() does. A state of 0 is sent too, so
that a throttle cleared while the radio was off is cleared in the
firmware. Let ath11k_thermal_set_throttling() send in
ATH11K_STATE_RESTARTED too, the state ath11k_mac_op_start() sets on
that restart.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: 2a63bbca06b2 ("ath11k: add thermal cooling device support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c     | 5 +++++
 drivers/net/wireless/ath/ath11k/thermal.c | 4 +++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..8b448f1a50ebb 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6744,6 +6744,11 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 		}
 	}
 
+	/* A firmware that was restarted, or a throttle state set while the
+	 * radio was off, does not have the current throttle state yet.
+	 */
+	ath11k_thermal_set_throttling(ar, ar->thermal.throttle_state);
+
 	mutex_unlock(&ar->conf_mutex);
 
 	rcu_assign_pointer(ab->pdevs_active[ar->pdev_idx],
diff --git a/drivers/net/wireless/ath/ath11k/thermal.c b/drivers/net/wireless/ath/ath11k/thermal.c
index 67246b5ca5bf1..15ecc037a0657 100644
--- a/drivers/net/wireless/ath/ath11k/thermal.c
+++ b/drivers/net/wireless/ath/ath11k/thermal.c
@@ -132,7 +132,9 @@ int ath11k_thermal_set_throttling(struct ath11k *ar, u32 throttle_state)
 
 	lockdep_assert_held(&ar->conf_mutex);
 
-	if (ar->state != ATH11K_STATE_ON)
+	/* ath11k_mac_op_start() sends the state when the radio starts */
+	if (ar->state != ATH11K_STATE_ON &&
+	    ar->state != ATH11K_STATE_RESTARTED)
 		return 0;
 
 	memset(&param, 0, sizeof(param));
-- 
2.53.0


