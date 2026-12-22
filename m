Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D85F5606A339
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 21:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SLhwFCGL;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=McB9+Fvx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=I6Nzqv9NS8BKE32LjaIZi6ubHG9sq9Sw4ipQyRiO9MY=; b=SLhwFCGLgrhMfc
	PqV13xU5dQyDjOrOGNPMB4bv1E1QO/aSvp9NPqQYy8NqqjS2Yjo+KH0hCv3gw9I3GZF9bd4zdeoQL
	4opSsdtv1NM2hsR6j3yXjYpXeiOAYnYp4yGCuXXkjVNvuNgRoIjxrxPtrb1YH99kQc4luppeizMpQ
	BZ+i9tqqJrMRlC22JfVp364dPw3qHik0UkxOhX9CH2amdMRumtpG5oLw1FGiNTDvk8oW2uz1/uAKN
	argnHQ68Unuh+Q4gojTPrhaB4YK3fLTMGNCUnXWthV1BnsxTk8owGiglGqjBX1CJWtlOoglJCeZam
	TL/F8ExVHIcYahqrOi4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7pS-0000000Bf6j-29p4;
	Tue, 22 Dec 2026 21:55:30 +0000
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7pG-0000000Beqt-08tr
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 21:55:29 +0000
Received: by mail-ed1-x536.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so1360050a12.0
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 13:55:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976516; x=1798581316; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I6Nzqv9NS8BKE32LjaIZi6ubHG9sq9Sw4ipQyRiO9MY=;
        b=McB9+Fvxg/SkFWv8wsi3ufebfNzXOhSCgX0yRA83oB2q+7eEQosFdgDYwQMfLq6HsZ
         wS2/WdeVdYHx/YMPUd5rziUd5W5ffF8UrqXujIt4QGjAs7bpv58UCs/UaipK2sNdFK9m
         KTgHkUC/eBa+ghHgaVlPxlfKrsIp2WxdLOh1IIbXRLF6baz0Atdn3OsEqOeIZVHs2S7D
         oLquDXwkGj1MGi06XanKgnPRNTwvUJAE41r1Wr2qaduo7kH06IrjZxGmwR94YBTX+C6a
         a0ioDkrgE0J0Vq6Zosn7cZErFCcSsU4N8+OOa5QL2deIpOgKCF3FhDJBvUXO7m5KRZ/o
         d7UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976516; x=1798581316;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I6Nzqv9NS8BKE32LjaIZi6ubHG9sq9Sw4ipQyRiO9MY=;
        b=tBuKuF224OoWirw7HtZBoO3uPz9mat2E7gUqy1eggVM99JRfMvRMHPZFaAKe72AyX0
         EOcqizUk4zv9Zwnp+hNuPJ2vG5qA/w+IpNeoqYG1kE/JCoaiIPuyNB3AiaQO6TqKmsb7
         B0lk2vUelynCOj91q/KSuJ9a3+MvuPuKNMkPCOQEZUufFcbcE0DR3wDWVY7mvzL8U2S+
         M4jDoShORhAUM+F8GoX+kujHf2w6SCaVqquXS7w41DwhrEvt20uAQrJNJvf6kchAVlrE
         Coe5csm3Y0liG0T6Al8CIVt6E2kaM9CqdBmIgwh1novq4vIJDl+asrHPFISjoBH2MuR9
         /cPg==
X-Gm-Message-State: AB4q+uGDe/USJcgCcJbk8u0vSBQnyu7vuCpiFXC9DD5ue8FD5xorJ1rH
	LwBw5EdmsT75Coo5wPV9dYCNWa8gc5baDfh6unoXTHfLA3jx6W8GRJYIBF/wiuMosQ==
X-Gm-Gg: AZFdTZdClRz3ZAv3P3oqXU0UcUkZf40GCLjOLg495mFgRzEK5V7zF3juzQr+zsZ+f0+
	Tj3cVaSu2OTCr6b/AK+M7pppztTt0y6v2iPpKhi0xasS9FvWq1PLiVyVTpYQOmVKZsBpl+NeOno
	bxqd9aoCJZaq7PZrcdYqhknGG7DFLU5T5ifIPo/lOkfU18g1B8qEJvVSSflYLYin7sHhX6vwuZe
	H2fzaE+Q+pHidsbjnJzy4fyk5p3k50Vc7HfUaudlNWJzkZBTY8YjdFMCEefPycZUXVDAoX7dIYy
	/soJP9d/0ly6ndR6YjbZ+xRIVfGM7N+QrgDzuP0ajygpetCg2csG5XdLITVaMFRNuVI065ZCL6A
	rE+m34ifKtGjQAOtYMG4569FqXYYJRZR7R2UBCO2gr9ltBS6e9I4I8w6zvUXu6wLagSw68CLKpl
	AtPYXjwh8kylqEE89hm7pnuRTSWLwOheMkocbhztT5jUbPwKFuzxlfwSAVWtB73bOpZoA0v+rS5
	UsCXdIA0PrIomXubKYG/Ci/iIfFkSGet+ThFKXG6Lv/99KegXlxoXTTArYS+TFULnuYh7JMdC32
	HEui0AxtFcJSJLrlFBXrHg2vJKM5do7fFS/Z0gBAxZ6lBstRqF0+FLD/8ANpsr1AiiLIQCaek2g
	loBFqgTiBynvA33CQKdO42ar3mRKqF5dIh+6ur5e2KijaupIYAwQ7sxsPgjqRa89OHv55fyDRfq
	Y7bXO+yZNLpq6SmnxmQdhBThGIZRtHqrAOtxMktenRyJ1u8BjqyTGsjrDLkMBmQLCysZKct2eTn
	iShdf+kaSOro1fK0/qT/tJ2H2CWE3aU7gy4yu8Ov56VT6PzQt2B4UPn2Vvow5Dx+npL8AFMlGUx
	c+cdEA2Fxwe92HpNVqIlNPv0PGY2zzRe
X-Received: by 2002:a05:6402:11ce:b0:6b6:ef7f:600d with SMTP id 4fb4d7f45d1cf-6d2ff8cb660mr2157372a12.21.1797976516078;
        Tue, 22 Dec 2026 13:55:16 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:15 -0800 (PST)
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
Subject: [PATCH ath-next v5 09/15] wifi: ath11k: release the QMI handle when the QMI service init fails
Date: Tue, 22 Dec 2026 22:54:51 +0100
Message-ID: <20261222215457.2646267-10-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222215457.2646267-1-julius@bairaktaris.de>
References: <20261222215457.2646267-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_135518_088063_7602EA1D 
X-CRM114-Status: GOOD (  10.19  )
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

ath11k_qmi_init_service() returns an error without releasing the QMI
handle it initialised when alloc_ordered_workqueue() or qmi_add_lookup()
fails. Its caller ath11k_core_soc_create() does not call
ath11k_qmi_deinit_service() in that case, so the handle's socket,
workqueue and receive buffer are leaked.

Release the handle on both error paths.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Tested-by: Christopher Griffin <christophergriffin05@gmail.com> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/qmi.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/qmi.c b/drivers/net/wireless/ath/ath11k/qmi.c
index aee32aec8732b..3ce7c4e5c51c2 100644
--- a/drivers/net/wireless/ath/ath11k/qmi.c
+++ b/drivers/net/wireless/ath/ath11k/qmi.c
@@ -3334,7 +3334,8 @@ int ath11k_qmi_init_service(struct ath11k_base *ab)
 	ab->qmi.event_wq = alloc_ordered_workqueue("ath11k_qmi_driver_event", 0);
 	if (!ab->qmi.event_wq) {
 		ath11k_err(ab, "failed to allocate workqueue\n");
-		return -EFAULT;
+		ret = -EFAULT;
+		goto err_release_handle;
 	}
 
 	INIT_LIST_HEAD(&ab->qmi.event_list);
@@ -3347,9 +3348,14 @@ int ath11k_qmi_init_service(struct ath11k_base *ab)
 	if (ret < 0) {
 		ath11k_warn(ab, "failed to add qmi lookup: %d\n", ret);
 		destroy_workqueue(ab->qmi.event_wq);
-		return ret;
+		goto err_release_handle;
 	}
 
+	return ret;
+
+err_release_handle:
+	qmi_handle_release(&ab->qmi.handle);
+
 	return ret;
 }
 
-- 
2.53.0


