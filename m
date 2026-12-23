Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E531D60A381E
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 13:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LUg47Baf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=s8cOHBke;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=T0oB5wui
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IJjngRW4fbsS27swGI/przwKAidNPekKcaGmRfDDsOQ=; b=LUg47Baf0zlqAZ
	LhJRwsHKbMBmHaMKeeWNHNY3HhSZWNfJpEOmp5N6gNajqHksJbmqliBIt1XB5OsEvRol4eQI7urRt
	wRhFIdwDIZQaNBomXz+HoAh6F+HcjIfPlVFtiFHO95Y/WgrBCyFPo64MfTuY4RmzfsCzL0d5HHZVx
	O0YE9He4Gx8MmO/o6OuHq2fhWPp8Q4SMvb4lxGihJwbbJaxTLDJWy8JaQkXt5jN06kutQg4RBoAFF
	UoL+a7qEhSKz97SuPPOfedtSNrpZUjzo/1VHnsCbwVIOrA7AFyGpiYsX2YBzMjebqg7MDweMofqCQ
	zDsMnIe402G98DpgjOMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMj-0000000DTWU-2XMr;
	Wed, 23 Dec 2026 13:26:49 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMf-0000000DTPj-49RH
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 13:26:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=IJjngRW4fbsS27swGI/przwKAidNPekKcaGmRfDDsOQ=; b=s8cOHBkemPpIIwz9Kbh8U02qJl
	7BmzvhJv1Ms23JzOGfeMBJM6TWTyXp4WBqm6OK/SrSPltDXFQtu/CHajzuz8keAvhhwhz1Kr0Kc2M
	woUWZ6Td0+iVJ1UAduUKqFLlyMkxQFCFw3RuSRNibx+6vxlFcyx3Ipj6dL1JVvUHzDsYW4lzIcdsI
	X5nItR0Du/1DLSMrNTTK/SqO+Xne27qOV5WDGTSJ6qa4QR/OfVmC/BAixwYWdbi+j/UAc0UScN1x+
	kBCM6j6etiofnOmp/YGFpYHe6eSpl+AI5QuY1DlLimPEEU1P3erzC74+6Md6PcWkPE57jWPF84GLg
	pd8EO/CA==;
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMb-00000008LTd-3EiC
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 13:26:44 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c566b9e2899so300749766b.0
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 05:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032400; x=1798637200; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IJjngRW4fbsS27swGI/przwKAidNPekKcaGmRfDDsOQ=;
        b=T0oB5wui11hns/7mZ2P4IXR5wmZO6I1WWWo1XUSEY2WSR0PoP1zqgXIN6eLJSZ5Iew
         PotFWS1b7ssHwo55s8IudfUpwoXDgjjgwqXOdL0rSHsoJXz0yG/ldAPtlOImG3XXVTRR
         Xvlt2syVKGms3LdjaLWl7buqCLuSVKat+75vs3pF3FVCnk2id0aau2tv2Yphsg2mufQI
         /eP4zYmT0/FMhzwaYZcT3vX/97HKE55XZqQI56ii7VXp3F+ESw3m2yufynTM+ihmJl6i
         9wUTBkngim0BwL5reBq36QKWFatxdtIqXgD0kjaS0lkSjCdNQxVG1lIy/AwadMYeIRmY
         h5VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032400; x=1798637200;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IJjngRW4fbsS27swGI/przwKAidNPekKcaGmRfDDsOQ=;
        b=ZUzBz401QO1VeeDxZrUnOZkC9Dg4RFR6bwKtFlAblQQ8lbY2BlayoLcrsp0fcAY3hJ
         3WjvLZ0SyDYzxck+SQUtq858wmSmC/xmlTBiKUU/1H+93Pwa+N6EryYVlW94CmA0/2ed
         unevynnfsg8S2a+bE9na2xHCQCF3JpAj/L2cZO1YwK6tZENMj99rR/3Fmg7jMZc++bzP
         K4HQNTzn+hh4IbjW0B7yhly2yIl5tVj88fZjLXsRfTWyVH/6kXq5OYxTVqEaxf/J8JLe
         i6wLxIAmluxp5L/ijPsyZZNcb9z7j4quVKhs6jp3attpvzzdTxUhp1Po7wVCm84gDqRP
         /3gA==
X-Forwarded-Encrypted: i=1; AL+hErE43ikzsvTVyg/LntVhkViIk4bGv+LWgPUZ6YVrUZFOV4ziFzZ2zRFpZTfkovbfamQKt39N09g=@lists.infradead.org
X-Gm-Message-State: AB4q+uGNNDUxNHUC6KAhWNl/zQ4Tzy5UUlx4IuCsXuXC//oTcp+hSxmf
	rGWdFZrvMButkcUeXmHvMpzeKrFQzaBnORRiyQWA1EenVoyBbCeyDGxXfETSKjOkGg==
X-Gm-Gg: AZFdTZdPCxkqCjVB+CTCfe/1m1j00Qg2jvfW5Q75h6tMHJWmEGpjAOfwoqewtNfyMs2
	U0OI4L6RR4h1NlFL6XrKuRnTIGMNNh6uVc/sTWe8I5GZTAeIZ2xxwylXsXyS0EGOtRfqo0b7upD
	2+UTwWmG47BRVvoQbwUbYymMvGBH9Awlsa5QjlTkgzQWnAevhW0nXw/r8Z29rs1kP4qSWuqPVCO
	vDDvvuD2+QSeTJuWEnF1JAGxU3BbNwx3FwZ1w+stl1ObLfGw70uKWkHDjOD1UFazwBcoEwgL/8X
	mE1THfUJ8eG6O7Enwmvp8hk5/Kzw7e0r5aV0gmG8rGm7ToPnavLGPuCfR6KLj7k7ImZNkLXoavY
	RK0ihaMDlskHeXnSIN1vvnbRhL7GjDgjBHld7VWKjOLDfAP/TDyiXlNlLQc3TXNx7jdZ6Ua3H9V
	fZwqFG3gvRc/iaHWP3eoOwl2rVwoQcHCY30/gFTrmKPNrvorOQ5w6i3d1EH8r9tk04l/jXpdrpT
	o0xM0KFUuWIoplq7IY8/gz7AamreWFg7NcU3cHCf93JgkPKWaenWERRzX/Kle99f5TgxDL7Mq5f
	vH6GG6CUUtSXZK/fGNzER8OQp9dpWFhz8p9SvILLBuWrRpbXvXLjG1uO6kt0eReb2S2h4844HmA
	66OGVUlR0HrrsFJXza0LuZJWAWaxalQyqk3Asr6LGGThBJMnebFnxyrssQM0hB+1wLxnpqb/4e7
	lDY9tYPf5F+dRw+C7Cp0sPjQydYvg/mQHmlt5dxS+YJbs8k3eJ40iI/T3GOt8TrgvGfwR2/8f1c
	mdEfjdKlHVT9WUkEsS/zUR94LGy7DaoYod3W8t4pdeOpY8k1j5sNhu2LlEyodi0ZSwFQKa+QqBX
	KZq/o4z4L5dcwizcQTANp5roD35RQwLMfg==
X-Received: by 2002:a17:907:a089:b0:c59:9709:f357 with SMTP id a640c23a62f3a-c59ea5ff7c6mr400856766b.3.1798032400160;
        Wed, 23 Dec 2026 05:26:40 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:39 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 04/14] wifi: ath11k: free the TX buffer of an unknown HTT completion status
Date: Wed, 23 Dec 2026 14:26:23 +0100
Message-ID: <aa9160a41d9f6d883a60f98e79b7bafe868c7e6f.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_132641_884948_D97AB823 
X-CRM114-Status: GOOD (  10.41  )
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

ath11k_dp_tx_process_htt_tx_complete() warns about a completion status
it does not know and leaves the frame in the TX IDR. Nothing completes
it later: the frame stays DMA mapped, keeps its IDR slot and its count
in num_tx_pending until the IDR is torn down, so
ath11k_mac_flush_tx_complete() waits for it until its timeout.

The firmware releases the buffer with such a status as it does with
REINJ and INSPECT. Qualcomm's open source host driver for this
hardware generation (the WLAN host common tree on CodeLinaro,
dp_tx_process_htt_completion_li()) frees the descriptor for every
status other than the ones it handles, and treats MEC_NOTIFY alone as a
notification that does not release the buffer.
Free the buffer as for REINJ and INSPECT, and say on MEC_NOTIFY why it
is left alone.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 52154939cb056..e54e2cc199fd2 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -420,11 +420,13 @@ ath11k_dp_tx_process_htt_tx_complete(struct ath11k_base *ab,
 		break;
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_MEC_NOTIFY:
 		/* This event is to be handled only when the driver decides to
-		 * use WDS offload functionality.
+		 * use WDS offload functionality. It does not release the
+		 * buffer; the frame completes through the TQM.
 		 */
 		break;
 	default:
 		ath11k_warn(ab, "Unknown htt tx status %d\n", wbm_status);
+		ath11k_dp_tx_free_txbuf(ab, msdu_id, tx_ring);
 		break;
 	}
 }
-- 
2.53.0


