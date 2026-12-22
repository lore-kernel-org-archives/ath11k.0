Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 966D2606A6A0
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 21:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m0Y7glz3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=gWiK2e7/;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xuKBuwtD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=o0X9ITJghm9AXM9W/b/EjimmwApGDLR+sovlDoxNN4Q=; b=m0Y7glz3lugvbw
	90MtsRJT3Ui74Mz5d1e1q3MTH3dWKzEDEHQuwuSZ7m5kpR0Pvp86xLEeKi5ZgG6rL8+ZkryVkn4Yq
	yFyrcEjtySpVRK4+1WgWJkQ7OX4jly0YyLt7IhNvVmpU5gwFfc9mTZBnqMXw7dUa501Vi3dsGGeOe
	8xZFBVDvzHV0TsK6Luos6/GDH8gWTeo9EiYu6/HnNcc3HRXkXHEjDBIWv0YcgE6/hzpgYcTHiMcOn
	iR8AozLwtN2H4AEUl0MwF2Xw6J4Wb73o4X/Q3brx2S+Pwl+JGTWZMIbd9jAoGVuvffDA572crDwKw
	g70H8Rmlwol90Ry9ldoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7pP-0000000Bf3O-1C2K;
	Tue, 22 Dec 2026 21:55:27 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7pO-0000000Bf1X-2VLi
	for ath11k@bombadil.infradead.org;
	Tue, 22 Dec 2026 21:55:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=o0X9ITJghm9AXM9W/b/EjimmwApGDLR+sovlDoxNN4Q=; b=gWiK2e7/1bq3v5FXlXGtAW2SQS
	Rsax8F2HXj+C7R6awnx7v0nVpSBTfeJl4yY2i/gfPv+qIV/dlYW291yXT0sYHrQM/UDbVIenVH+4O
	En4hMhYJnHmEPBZQdRwH7neX139YLgmYI/91XMt+VUUyICe3UDVzRyqMNA5SvHjdaWEAta6h1Gdh4
	M0MXJxsAD9/8YFgQDC2E1xnzsVoVe60fjwtAQogL+EDvpLJjCBEdJaGWzHF+BUvDxlV/fwemk29yJ
	MEUAb0qISz3qbH1jkCCHUDFeKUHHc3hGPJ1ZoRhYP3jqY01pq4YeJ5vthtl0W096jRmszmMwmks97
	oabC0h8w==;
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7pL-00000005nsE-105X
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 21:55:25 +0000
Received: by mail-ed1-x533.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso2581599a12.1
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 13:55:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976520; x=1798581320; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o0X9ITJghm9AXM9W/b/EjimmwApGDLR+sovlDoxNN4Q=;
        b=xuKBuwtDe8lg/0pkTQcCSsy7vEcXj/SfYopE8+fSRGL8sqroga1MXmAXWxVNGdSLOk
         /mfc0jyxbuLFKOgkXZgRZFk5LnbW+aoPrwkvD4ujEoERic8RBOBUbZ63S/Of8bKdxdoG
         O3ROhdG2aLRoZVstu8UKIx2PIyYPLvbjXT1nlKzmQK+C5d+Zrny3YpAezwK0tYBZb0fc
         Q7bTp4Pp+ApkKExwaQSm4Ch1TO0kyX6AHuijFm7W5pIQXejB3rYLY9MyhTT9uLqwhcM8
         tWmEU92wpKXf1nVvjYnXQnzV9d1UgSOjMkvrcDamssYmEEPldwalflZcQ8g/uBDJ9tuP
         rZaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976520; x=1798581320;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o0X9ITJghm9AXM9W/b/EjimmwApGDLR+sovlDoxNN4Q=;
        b=ml/OjyK3RnuqlT4RW9CDhGjjIoqOx64e5gTBSlSo8L8LAXtpbnXRLbo69z/FjN3Qr8
         NW9hmYKWxr6ZqQ0SWJ/NHvG8iaBSsLscAfS77RqSBekLFXe3TiX4t+cMq/b+G38+7UdC
         JMnfGRhhZTjEOygjHxO3i4B+QPKmVJt+aQ1NaIXfUNCNvVMMTxnOsXhYch6FSWnwBJCk
         rjWc+7tBbD93EN+gisVwsMYCxlNOn10qr876546UQtCsiXM4r9BqOUQH8HFiTs7O+eis
         NS9Mqee07kRRPkmks7fNld8uvR9QMQF1rvOAK4qLEn5vDQ1JSuQJUR29VTMzxZZpc/+a
         Azrw==
X-Gm-Message-State: AB4q+uEw8UC+xmDy3J0RX81iuAFSc6ZrMfYEcZKlQ6CUmvS13mQp8j/D
	D0ZQMCEAQZRXApmHCphITEoXIfqSPQ7alwhbgwCr9M81cJgLhwwQ3OzFFpE2q0433w==
X-Gm-Gg: AZFdTZfApfMEmBlvSsMZ+Yyb0ebmD7xkzYdRVHDjnhQRCISwoFd2wpM/MMJW9uqpp1W
	Op0P6tRNr6r/cEY+wcbC4JRUTGxH+6wIGeTj07tleXfXJavqpyBJ5UXYq2bzDsdgdRSmec+P47K
	jChGt6zJaeV0wZ82kDygnYQvbtNz2GdPx705WDCUNDRNdP6k8QvcgWqff6743DDZS7AJSReZoRc
	sAgh87xztZH4JSBh1SMf496xlPxdIrC1XHDUwpMkPFvm7FzrWozeNnTIJ0rjrmPnZQGCtaBR3Q0
	xYl4iiwGnqN8M96EkQO56Qe76HvAB2NqDL6+mCv8X9Lcul+zxfMPjIJfJk+onPRu+6RPozPhItc
	/IweWM+G9xD+Tm9HHsV4QtQVQsNSnGDm/xax8B25FraZgyWFkX6Wtd0Gcn2nAXcurPCSwUX2yTb
	UyqzqDjcFMpWIQUAoflQsuzf72eiBWuLt2+q3lsqI+52oPNf03oVSXpqYgtECP5aGeIYjvkEkqO
	oI9nITHOn9hp76oiHbZNp038bIxVNLR8Q75D513tczysuzb/SPI8hJltHAl1xncfrCPlJ6oi2hh
	ggTohHFKmcWG6SpizE116z06RqKcyE4Y99tKq2K45KCphgla/pHi84GbmtQt9NhwO0D5r6+dgGT
	ZjqdnJZ4f/AdxT7K/wSf199twd531RdjcFyXA3aSTpRc6gB0xeyfAbOLPPINFMwwcvesCYR84VT
	+axQB4rHGkRRhzSZzMw1u2qA90Vvcw4Wsh1ic4vr7tJdV3uGxNn0gwTmrbEVvBhlB6uy1UFYnyV
	jD0K6sUwRb6cOKr1oT5jFBklkDTEVyua+vruPoJht7CbXDiI78DTHfRmRF/+PCjIWRVSy+dN/fP
	KfnaZtseHgbcyu+0DHwzi4og+EXKg6Y=
X-Received: by 2002:a05:6402:158e:b0:6cb:7a4a:b955 with SMTP id 4fb4d7f45d1cf-6d2ffda31b4mr2086558a12.15.1797976520508;
        Tue, 22 Dec 2026 13:55:20 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:20 -0800 (PST)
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
Subject: [PATCH ath-next v5 11/15] wifi: ath11k: free the queued QMI events when the QMI service is torn down
Date: Tue, 22 Dec 2026 22:54:53 +0100
Message-ID: <20261222215457.2646267-12-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222215457.2646267-1-julius@bairaktaris.de>
References: <20261222215457.2646267-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_215523_304121_8BCE3CC3 
X-CRM114-Status: GOOD (  10.40  )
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

ath11k_qmi_deinit_service() releases the QMI handle, cancels the event
work and destroys its workqueue, but frees no event still on
qmi->event_list. Releasing the handle reports the exit of every server
it knew, so ath11k_qmi_ops_del_server() queues a SERVER_EXIT event there
on every removal with a known server, and the event work stops early
once ATH11K_FLAG_UNREGISTERING is set and leaves the rest of the list.
These events are leaked.

Free the events left on the list once the handle is released and the
work is cancelled, when nothing can add or take one any more.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Tested-by: Christopher Griffin <christophergriffin05@gmail.com> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/qmi.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/qmi.c b/drivers/net/wireless/ath/ath11k/qmi.c
index 3ce7c4e5c51c2..4a3837958e010 100644
--- a/drivers/net/wireless/ath/ath11k/qmi.c
+++ b/drivers/net/wireless/ath/ath11k/qmi.c
@@ -3361,9 +3361,18 @@ int ath11k_qmi_init_service(struct ath11k_base *ab)
 
 void ath11k_qmi_deinit_service(struct ath11k_base *ab)
 {
+	struct ath11k_qmi_driver_event *event, *tmp;
+
 	qmi_handle_release(&ab->qmi.handle);
 	cancel_work_sync(&ab->qmi.event_work);
 	destroy_workqueue(ab->qmi.event_wq);
+
+	/* The handle is released and the work gone: free what is left */
+	list_for_each_entry_safe(event, tmp, &ab->qmi.event_list, list) {
+		list_del(&event->list);
+		kfree(event);
+	}
+
 	ath11k_qmi_m3_free(ab);
 	ath11k_qmi_free_target_mem_chunk(ab);
 }
-- 
2.53.0


