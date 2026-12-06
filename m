Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD3F606A335
	for <ath11k@archiver.kernel.org>; Sun,  6 Dec 2026 23:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=msqT8BL9;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=z8GcN6uc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NbEd3Lyl9Tvknjpr1bcvvFJFctKnci6h1SjS4E6DF6I=; b=msqT8BL9BD2GAT
	jJHAXMSEenlOWwdl1QNRUojqpzZSMORB5lq58UFeVjMLKSxA4IJUuWVEuUNsca6N5zx59amKu4cHs
	x3HYtFk1Mc1+sZ5G6hhZ1iB59az4A3jduxObc9ZvC+rSH622+Xb4swgjEAE5GBtJQ2k5T9Lq/gxoA
	CRQ4qQkWuiqrIfguoWL5+jOGO7NxdVAU83HkmFd3HFKlyQJJdLQ/pwyq3elqIrUE4WHWtzn/xN3zl
	L6AkcnmHNz1vbl85jZgGqFvdQxsqwiaMr7CaqrZCgmSzwZdu3oDjkdPpkYaAGGZ7Yr8DQaQYeyz5+
	1KRGTYxTT1uB9V2nPT+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHm-00000004Bur-0oKT;
	Sun, 06 Dec 2026 23:04:50 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHi-00000004BoP-3LWz
	for ath11k@lists.infradead.org;
	Sun, 06 Dec 2026 23:04:48 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c5545be0390so150870366b.2
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 15:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598284; x=1797203084; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NbEd3Lyl9Tvknjpr1bcvvFJFctKnci6h1SjS4E6DF6I=;
        b=z8GcN6uc2oKCf/GwRFVlmVX6XucY7m3aRyVAHHfJS4F2wiZV4v/UmL9n1YVHgEDvAC
         fHdm0YvSJtpt5a2A25hGuG9hPm9jdsRFETINWQqcmlfwu4VluNbWGmAL01l3SYB75xUc
         l810S4DJjSE+ntgc/QEV/RdvRUcTe4AA6V3s2ju9y/JCPUIot0+weE6G1dY2KV4EWhpH
         K4cGJr8pwrJdhOYXrK8/z2a8kAPv2k2LT3DJZ6VPV+5SAwaQWB+dujbMx9TQYHZYMQFo
         2WqRhevtJ111Q2fhhI7xE2FH8RcOXg94R7Roh0OwKa2Nq136s/K+SK6aUyqU02MBBlw5
         LjWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598284; x=1797203084;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NbEd3Lyl9Tvknjpr1bcvvFJFctKnci6h1SjS4E6DF6I=;
        b=ZayZjWMVySPtYiN2y1KfoYo5mDwS+chlXelhkd/z1vojz3aUK79KGKdTHVu6x77USW
         E0xH0NhNC+uSpBj/uBAPBtam/g3Qj7Nsh9pyaLqlAg/inNzKPKCdYKMo7T1qy1LzLmOT
         2V+aZIfu4Lt5/oBrvBV3nIlN+OLXWuhgYta83xC8cN5brWKIcl8KdxSCJPa01o29w65T
         jQUQdpMX6ePzJIWJYcU+GdvIXa9MOzqTwJM9wbH8nKT14LlbzvJNWtdrD6xISckInCBX
         /sPxxmGXlaVWEDxw18AN6dS3Wi+NqvrUsfVtpIyzB0jSM8Wwl3K7HpWwhtgYXws3kJe8
         E3Ow==
X-Gm-Message-State: APuU4Z/j+6fWARoTYZiwNC3iKhnk1daxVs8/cBKN6bezO14nPeMesmZK
	v4eWzZtLjlIAlW3ZTUyqocPR/caDcXF1kdsRbl1KeuETEhY6JGNhBbwKRBLLmT/siQ==
X-Gm-Gg: AZFdTZfKBPrCjPoy5opRBLQJ0HdmuXWWiVsglR2aOlFTUfisKF1IBiue6v5ehFaFAaP
	dYUuSW53V76ZIm5e7XsITHY94C1gvGp9OsEU2Kul+oQHfIOgjb7WXdTbI+bazznnlXDMcEer1YZ
	8vHddIJwzrjGSuqc3+kH9+ScolB3JgVOoPnrekT+MoYj8KHcMRZ/u3GjR0xYGBXlxonPDJLU0ma
	a9TDnzKVTb5J8a2FdwgEDN7c3w2R2TwQEW8fG5ZbP9+Pa03QWjEqr9udttiefL9gL1/lJBOsXWG
	spl3KizKO4VpovpzYnyEf0HSGh6TszvGGaZELx9cPOOa7VNZ/xWgi1kmHWDw2KxxDvy3aW0BeNl
	3z1pdj2oxkOQM5mil4yQ1Gw1CDJsL/NL/xX25PJ//vWjHHNdw8vA/0/bN9uBwNz22gxfBHKmHlM
	sWaspBEFWkVLXUYREWEKyYQ0ONsPG+ZYK1tIjiL4JxQL7LCJJ3rON+DEgNze72+5yD0LzVEQLMd
	Cr17ZW362t+2lI3la5kFZeyw/2wBuwghkR6Z7hDTKoLKTaVm7xi8DsmifwOQNMkliKaeTXQ0z21
	jpcnKf9m63cEK/6hiuLmKU8Yc1OLH2+UF5UlLivZIXW1QhHgjfUxG9OAExxlInMStXjBrHEDKCZ
	AkcEC886bUc8/2bBUTy/g/WIQUqwKRi6ybJ+ls1w8uNw5v58jZNljPzvE75Lox1Cbl0cVMBR54f
	+P0i1uHR8rXF+54NFCBEV1iqkoFYfEry3bOAD0uzrxu05kI0oS7YQ67z/Co/vCBTnbmSyawPNeP
	LmVrgwTiENoNJGYoqKZXfAPA1jvJjNDb+17QkNzEKCH21j1OIPWTplGXRZM8Sch6qCTdXInFKjo
	p7EVswCzYefuMIzq90u7bm/8drMyhibOPWnqFp5cgi4=
X-Received: by 2002:a17:907:fd17:b0:c46:6a50:40c2 with SMTP id a640c23a62f3a-c52624b710amr538773066b.39.1796598284495;
        Sun, 06 Dec 2026 15:04:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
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
	Wen Gong <quic_wgong@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>
Subject: [PATCH ath-next 04/13] wifi: ath11k: cancel the restart work on PCI removal and shutdown
Date: Mon,  7 Dec 2026 00:04:27 +0100
Message-ID: <20261206230436.620621-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230436.620621-1-julius@bairaktaris.de>
References: <20261206230436.620621-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_150446_945577_CC23A29C 
X-CRM114-Status: UNSURE (   8.07  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_qmi_driver_event_work() queues restart_work when the firmware
reports FW_INIT_DONE after a crash. ath11k_ahb_remove_prepare() cancels
it, but ath11k_pci_remove() cancels only reset_work and dump_work, and
the QMI event work runs until ath11k_qmi_deinit_service(), after
ath11k_core_deinit(). A restart work queued before or during the removal
then runs ath11k_core_reconfigure_on_crash() and the mac80211 restart
against radios ath11k_core_deinit() has destroyed, or is drained by
destroy_workqueue() in ath11k_core_free(). ath11k_pci_shutdown() cancels
the same two works only, so a restart work there brings the device back
up while or after ath11k_pci_power_down() powers it down.

Cancel the QMI event work, which does nothing once
ATH11K_FLAG_UNREGISTERING is set, and then the restart work, in both,
before ath11k_core_deinit() and ath11k_pci_power_down().

Fixes: 13da397f884d ("ath11k: add support for device recovery for QCA6390/WCN6855")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/pci.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/pci.c b/drivers/net/wireless/ath/ath11k/pci.c
index a163168f36176..772eaccc758ba 100644
--- a/drivers/net/wireless/ath/ath11k/pci.c
+++ b/drivers/net/wireless/ath/ath11k/pci.c
@@ -1193,6 +1193,12 @@ static void ath11k_pci_remove(struct pci_dev *pdev)
 
 	cancel_work_sync(&ab->reset_work);
 	cancel_work_sync(&ab->dump_work);
+	/*
+	 * The QMI event work queues the restart work, and does nothing once
+	 * ATH11K_FLAG_UNREGISTERING is set.
+	 */
+	cancel_work_sync(&ab->qmi.event_work);
+	cancel_work_sync(&ab->restart_work);
 	ath11k_core_deinit(ab);
 
 qmi_fail:
@@ -1221,6 +1227,8 @@ static void ath11k_pci_shutdown(struct pci_dev *pdev)
 
 	cancel_work_sync(&ab->reset_work);
 	cancel_work_sync(&ab->dump_work);
+	cancel_work_sync(&ab->qmi.event_work);
+	cancel_work_sync(&ab->restart_work);
 
 	ath11k_pci_power_down(ab, false);
 }
-- 
2.53.0


