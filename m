Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A3E060A2625
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q7t1aFZC;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hbXkfCnc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZsMK56dk/dAm6tX03RRl5t4TSgAU3LuiKwbaEzmJDVk=; b=Q7t1aFZCLktctC
	viRD7fHJNmbCjQRJUK+gxxCMsq3Xi8tpqrr6a785MHP84SQJrnNakVfH1omY6ssyWPr3szEV6m4Ax
	IzkICh3eD/gdQDgCVYE9EAG9sifUmXRDXaJgPTCiRwJnhiZr6kRkDLSb4YFaEuPrJit9FZFMzemJH
	ehXvfd6WTS6A7VLL3nFE7TNUdNJCs0XUtOrGzcj664yQ1L7N/naPIQNTvaWirlXOsTwll+dOX6Z00
	pjb4z88RiDLfVh8ZHAZM5o0CpAwflMfmC1Fmu0UfmL3khDIMcA91raZdIFDtb4p0PSNfyhV8TQRjF
	Ob7UBJNVEr62rCf6JDbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLu-0000000D9lH-1gPn;
	Wed, 23 Dec 2026 12:21:54 +0000
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLb-0000000D8uH-2Nfz
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:21:45 +0000
Received: by mail-ed1-x535.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso3446064a12.1
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028493; x=1798633293; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsMK56dk/dAm6tX03RRl5t4TSgAU3LuiKwbaEzmJDVk=;
        b=hbXkfCnceaj88d7N+OWRK/5o3lA0Y/Cahja9lhdabbjIn5PVXXH8zYPDVMjHZMeXJE
         RLyhy9QxyvKoZJ2943mcIK8j96IFkLL5/UU2bZjpv2r7G5j6+UFB9ej/K+aJIUlbxlgP
         XbF0zrvV4uC4XASvM69hSQbUtWIds6M62eVUBgS1II2/VRnzuVP17pVZRt8SFOMZm6uw
         FGRCBXHexm3cTiR0Mp9eE+lrUB5qjQFkYgYI3kObS49r/4wMWzwUdZFj33f+L0ruwYjY
         Wv1mODzMUSmShDCMb8Sa42MrYlDeQzc5iHeyfeqZy0u6PZ3fkRMBttZVVkJ0A9FXXmFw
         k4GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028493; x=1798633293;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZsMK56dk/dAm6tX03RRl5t4TSgAU3LuiKwbaEzmJDVk=;
        b=1ix6k/yCOJqCdZNejeNWfZSnev5STwlh/q4lJpJgobH/un+8z5NoMC1ACejqu1YGXR
         YOveMzELrPUlmyE719TWHbqNfp3GJfZBoZwcJjWppxqVVCBn1GZV7qskK4b6OKqCPbS4
         44lSRkNjMZBib1AdG/nwerBWqir2IQQNHYmGRUZtg7z+CKrHfavvQSPCSrTyRnpH8fbS
         DT1oMIQzjGvQAQSnZ3yBdKzYsdbb1pUDXSbQCrGB/9X/Oky+ZTODNuc5LGKIN3dW1z3Q
         UltY6CximNp17JQm/FELLg5BUQPc52J4z+2FsE4MlEqRbi4Lw3XfkVGn0MwMJqIWSTZl
         nLQQ==
X-Forwarded-Encrypted: i=1; AL+hErHYNzPQ4MMsy8eXzfVGcO9XbEa9Wlpr1EWC+Fv1P2mDTfmPG2OhW+jd7N7dyZPwZCGofjuujVw=@lists.infradead.org
X-Gm-Message-State: AB4q+uHTqWbPpkBIUAq2LZDPxB4mYklOkRsCsdHRJoSdPY9lPyLgCTxu
	em06qABrRerks26sR9lXBLZYGixXEy1+JH4CAKs8f+Pa/yqm5eoL8InQyAkm+qAc7A==
X-Gm-Gg: AZFdTZelV8XDaktIjRxSK6A9c8DZtLSrv2GFRimo4fMTVpA+BOOoKYmXEjffWKGBdjm
	tFYffwHtvZ9qV/uOKshiAmFc/E4DRyXrmA9eKolrwmuE8g5oO6mvkLrGK6QMJB3vRhRi2Rq6Ijl
	Bl0puiRycZfjDdQrZ5ngH0R8/lGey655MkJ9kEUncJDAwjjePatP9BLidN8T/jt09MxHk5M7mwJ
	ZhZF4qKMfCJmjPT00FY/wJQzkc2NOHuJefRZ8x1tZou4EmR61E0Qn4Hl1GZNwCrWF2oRV4nMNhT
	aZX7iR2IDEMTSQ9EebPhiD5wVBq8RTFYq1F77I24Gg/aezb6NIPcEaicm9H0P0qQIDovApe6m5f
	lufznXn/088EHAjfxcQbX6g+d3zGycv73ijRY5hchxYTz85Q61HXoyFlyTF1UbBnMyoWMFQ0VAC
	GoxOcz9uB8Ads2umPi72zETHhyfg0A8qMpBOS3nolfBEmU5L+JvkgimWLgUJhPuuKpkgZbY+fAn
	bixIRoIHpmqm3DJcSZa7s5xaqXpe/jo8oJr5b6z0KbMZCHhaybW9wZLNJZfW0bX6AiYqO40s7Ly
	vTYFcEjYOwiqBnLU06psy61OcEmjvzYVEadLbP6uN/x1qiVI4WpNCOHYepFZnZHkvsNQ7+xaOZg
	2CLESGtRr2dIH3ugYnBOhm6QYTI2qBs5DERJtXuCT+xXc3jDzMUTbKPESI7fDEk9iDQMBWyjAw8
	HBQKNfPd/f0u6AolbtZCNZBo15LK3e8yOIbWHEvUSBhXwqFmyb2uxwKwizPDttkPzSm/60hBybS
	Nm+iZJfNJSkWU9IvmN1x5YB1+AwoweRknYAWWeqzmTQQFAY1oOI+7ZkC1r5FFXnlrB/QVwlvdYS
	HHUR4IR4xrWRu6ZA0cK179NJWB6ClYH8fQ==
X-Received: by 2002:a17:907:3e85:b0:c59:b221:e1ed with SMTP id a640c23a62f3a-c59e126d823mr480410266b.10.1798028493480;
        Wed, 23 Dec 2026 04:21:33 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:33 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Kang Yang <kang.yang@oss.qualcomm.com>,
	Aloka Dixit <quic_alokad@quicinc.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 06/11] wifi: ath12k: keep the monitor filter when ext_rx_stats is written
Date: Wed, 23 Dec 2026 13:21:21 +0100
Message-ID: <76413be433ac2329494a1212c17ecd9c09c97002.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042137_957882_987BFB40 
X-CRM114-Status: GOOD (  10.46  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The extended RX statistics and a monitor interface share the monitor
destination ring. Writing ext_rx_stats replaces the filter of the ring,
also while a monitor runs. The monitor then gets neither the frames of
other networks nor the TLVs with the data.

Only note the filter in this case. The one of the monitor includes all
TLVs of the statistics, and ath12k_mac_monitor_stop() sets the noted one.

Fixes: 2c4c3aff7362 ("wifi: ath12k: add monitor interface support on QCN9274")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/debugfs.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/debugfs.c b/drivers/net/wireless/ath/ath12k/debugfs.c
index 12791e267d1a8..10b5382d7113b 100644
--- a/drivers/net/wireless/ath/ath12k/debugfs.c
+++ b/drivers/net/wireless/ath/ath12k/debugfs.c
@@ -862,6 +862,10 @@ static ssize_t ath12k_write_extd_rx_stats(struct file *file,
 
 	ar->debug.rx_filter = tlv_filter.rx_filter;
 
+	/* A monitor asks for these TLVs too, and its stop sets rx_filter */
+	if (ar->monitor_started)
+		goto out;
+
 	for (i = 0; i < ar->ab->hw_params->num_rxdma_per_pdev; i++) {
 		ring_id = ar->dp.rxdma_mon_dst_ring[i].ring_id;
 		ret = ath12k_dp_tx_htt_rx_filter_setup(ar->ab, ring_id, ar->dp.mac_id + i,
@@ -874,6 +878,7 @@ static ssize_t ath12k_write_extd_rx_stats(struct file *file,
 		}
 	}
 
+out:
 	ar->debug.extd_rx_stats = !!enable;
 	ret = count;
 exit:
-- 
2.53.0


