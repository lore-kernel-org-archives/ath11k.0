Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15319606A333
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 21:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bBBpOQFD;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cMNPvMxX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/dXNOhGvFj0efGVedrBgHf2zW36lgDydPSXLuWY6UTc=; b=bBBpOQFDis9BqW
	0p8pVJLh3182nt9nGNYOsLERLvGj5aEWvXKunzjobo/m8CiOZ4yWGTgdn0Wig+BtJn4NAw2trM3TY
	Iiaj759NFnVZdJWL6XHDEj+jcSRzg6j7m/AjOzEXkzKsfKGSmb86BJQ1RjLfO5NT42GJ0LEF6ALCc
	Qh7FkiBQasCSu6IaR93cZ3dQZkySQCSnxt6jwZeAz3uU/3FeWLwjd1JyXoCshGrEORFiIXmzOJiNh
	HirYI8O6SChGKAqoU1WqQDkXFxkrSVwL9wI3fXJZ9DDCohn0hoiwueFojNtkB1UPRaq/bJZRczN+C
	TC1o7ULPFC15H36iNRyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7Qt-0000000Bc5m-3Fge;
	Tue, 22 Dec 2026 21:30:07 +0000
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7Qr-0000000Bc2X-2XEC
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 21:30:06 +0000
Received: by mail-ed1-x52c.google.com with SMTP id 4fb4d7f45d1cf-6d3aed79e43so1121360a12.3
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 13:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797975002; x=1798579802; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/dXNOhGvFj0efGVedrBgHf2zW36lgDydPSXLuWY6UTc=;
        b=cMNPvMxX2CxbjSLOWPaj7M7497XbmNRI91/NSCpoTEM/0YUqXa6FvbcW7RA91cf8b9
         2vdONTPKhLbGJM1KnYEFCjzAq4yB6kXwZeb7RTdnDFtz3fJi5OHzoR+TLft+xYGJ1QJb
         L3VpwSrV5UJPi29UWgPcfhhT1jcHv2DfKIXM0FFv3qtNpKBU5dbZR9FCSprsfueTQpav
         4/H9mrd2KE5CJ9AtPO/MkRb8qwWLVYPlvvSukL/jd9qeHfgnNzFlnl9XcDGg1J5XfBGO
         ujXt5T8VDiWqEcABugsvM3iYNY1E4uchPmUsaieuLuK5q/ZQQ7RNQx8GFzPWNIIa78zd
         QmxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975002; x=1798579802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/dXNOhGvFj0efGVedrBgHf2zW36lgDydPSXLuWY6UTc=;
        b=bOFGOiIxdqcxGrtRKYC2+3SVNLaglPpeNHB/3PFX7cz1RL/PIAxsWjNQl+qJ8IxXxY
         ybPkAw+5m6d/MxtrJ/cK2MmLLpxI/H4VwC0ShY6hBmiJtrnsBlyvNkr/pmDlYVmrKJhY
         L02t0Fd5kI9X2vMcFtzDcPqhmKB+EG8v9aySRw/GpWRUuMBootv7Z6aD8ZoCfDoZV0TX
         LXUPwGfrAo8eSJdAQEieUpcSW2wDN6EtyVNnuvWbd7R9DCVS0cxM+N7YOu/kHsVlOm2w
         bBTW5UR3i91Mu9ZoKa4uPTQYjSEQLzaEJzGegmAan+AqXXzbzzt7LxLBfa5QACmsJAf4
         nJZw==
X-Forwarded-Encrypted: i=1; AL+hErHBYAiuLb1DSSBbLLVJeunJDj4RBnq5sL4ikcK8fBLqDDO+HQNbKsMt5fk4D5UIvaeUUU/2+jQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uEVvUetPhbeDWvE9vcmj90DqmG69gApxP6Kxse7JXUfZEoWSzjK
	5HdNzgA72zFAU8/OpMMSYvSdC1Br1W1Ddd+jIdjCima65ncyTKMymglbjHXN3D1OlA==
X-Gm-Gg: AZFdTZczvtrmnlYfvYHiHzJsSacYiTZuqmZ0zN0tpQ1Io84X45Z+FSIQJxu4DQcHStQ
	/f6DHdeKrzSE7V5ExDQ9aXVjl6iI4ggmcwyVBbOlhfD6SVOlCfQmM0godxMdiAKZwZxJAmQ1mud
	J2QCBOXvtO/3izdfzBLgB1vnLSU4D6oySp+7YtVkhfFd8ivwqH8dqqbjhoZiLB+Upnr3q7dzG3s
	vEz8m0rsJW7iPciRpc1JT4co8ME7C+bE82I54T4IeF2Br3WmsLwATUMbwuzpUh0ChG2xMRQ+/YB
	csP1AFhtatqlHtYRWl8a82nW6mVAmhFxJUZf3NUerOWkWzbRG/njKyEjr4HeDyv+rbubYTFPpSk
	kVs54gFqLy2w+oc1gAcFn6hg0Nl9ZaN5K5Ozc/k4i3Ry4/jVLMVDtRKqINMoSpjCBixXOx1RlUg
	s8+TMBd42BsANRegai/KUV2+C8IbSYKkpyqrWRQZCJs+SIzYRbgWjo7xQZS0p6m7bX78SG1cXrc
	X9OEZTJD+r3vTdVwQxAlX4VI9cCjAkFL/AzTAXa9pmIhxfOv6LQ5JL7XA5tDvzWSty2p9/qnKxk
	+d3+cOhRnjVxiHJB3XgAFq512uaxZyY8shG/J7sEmgAex4q4h7RZ91C4k9bw4OCESMQnh9O5npz
	HLqvj4p6UZqLj/R8UwZGTvyz8ooUMmHBsbx0POm78IRsmPuXwm88WRPKQY+nC07tLzBCMhz5uQt
	0P58ueoL1aMe3XZsvXrFZdm6DAVVzh+07KFkOzMbgfSaWLpXw0WV1zeiELsheObkNViUb73kcrL
	vTyJeBGMeZXJqDSW3HQx47oveRQQ/1lEoERX/M0TUkybrRjWZEj7XEX4pV44AAwpmM1dooerGTe
	9anmDnbZz2qv1L8glCOnU2j86kGtHT4=
X-Received: by 2002:a05:6402:2489:b0:6d2:99f8:9884 with SMTP id 4fb4d7f45d1cf-6d2ffda175fmr2107673a12.27.1797975001755;
        Tue, 22 Dec 2026 13:30:01 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3f3ae0924sm388995a12.8.2026.12.22.13.29.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:30:00 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	linux-wireless@vger.kernel.org,
	devicetree@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ath-next 2/2] wifi: ath11k: support calibration data from NVMEM
Date: Tue, 22 Dec 2026 22:29:54 +0100
Message-ID: <20261222212954.1594349-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222212954.1594349-1-julius@bairaktaris.de>
References: <20261222212954.1594349-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_133005_674401_34F60F01 
X-CRM114-Status: GOOD (  16.00  )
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

From: Robert Marko <robimarko@gmail.com>

Allow ath11k devices to supply calibration data through a Device Tree
NVMEM cell named "calibration". This mirrors ath10k's calibration cell
support and lets boards use the in-flash calibration data directly,
without creating a firmware file in userspace.

The NVMEM cell is preferred to the existing per-device and generic
calibration files. If it is absent (or cannot be read), retain the
existing fallback behaviour.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Robert Marko <robimarko@gmail.com>
[julius: put the cell after each read, a firmware restart reads it again]
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/qmi.c | 48 +++++++++++++++++++++++++--
 1 file changed, 45 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/qmi.c b/drivers/net/wireless/ath/ath11k/qmi.c
index 7dc07339b9579..a7325fc6782c0 100644
--- a/drivers/net/wireless/ath/ath11k/qmi.c
+++ b/drivers/net/wireless/ath/ath11k/qmi.c
@@ -15,6 +15,7 @@
 #include <linux/of_reserved_mem.h>
 #include <linux/ioport.h>
 #include <linux/firmware.h>
+#include <linux/nvmem-consumer.h>
 #include <linux/of_irq.h>
 
 #define SLEEP_CLOCK_SELECT_INTERNAL_BIT	0x02
@@ -2410,14 +2411,45 @@ static int ath11k_qmi_load_file_target_mem(struct ath11k_base *ab,
 	return ret;
 }
 
+static int ath11k_qmi_get_caldata_nvmem(struct ath11k_base *ab,
+					void **data, u32 *len)
+{
+	struct nvmem_cell *cell;
+	size_t cell_len;
+	void *buf;
+
+	cell = nvmem_cell_get(ab->dev, "calibration");
+	if (IS_ERR(cell))
+		return PTR_ERR(cell);
+
+	buf = nvmem_cell_read(cell, &cell_len);
+	nvmem_cell_put(cell);
+	if (IS_ERR(buf))
+		return PTR_ERR(buf);
+
+	if (cell_len > ab->hw_params.fw.board_size) {
+		ath11k_warn(ab,
+			    "invalid calibration data length in nvmem-cell 'calibration': %zu > %zu\n",
+			    cell_len, ab->hw_params.fw.board_size);
+		kfree(buf);
+		return -EMSGSIZE;
+	}
+
+	*data = buf;
+	*len = cell_len;
+
+	return 0;
+}
+
 static int ath11k_qmi_load_bdf_qmi(struct ath11k_base *ab,
 				   bool regdb)
 {
 	struct device *dev = ab->dev;
 	char filename[ATH11K_QMI_MAX_BDF_FILE_NAME_SIZE];
-	const struct firmware *fw_entry;
 	struct ath11k_board_data bd;
 	u32 fw_size, file_type;
+	const struct firmware *fw_entry = NULL;
+	void *caldata = NULL;
 	int ret = 0, bdf_type;
 	const u8 *tmp;
 
@@ -2461,6 +2493,15 @@ static int ath11k_qmi_load_bdf_qmi(struct ath11k_base *ab,
 		fw_size = ATH11K_QMI_MAX_BDF_FILE_NAME_SIZE;
 	} else {
 		file_type = ATH11K_QMI_FILE_TYPE_CALDATA;
+		ret = ath11k_qmi_get_caldata_nvmem(ab, &caldata, &fw_size);
+		if (!ret) {
+			tmp = caldata;
+			goto load_caldata;
+		}
+
+		ath11k_dbg(ab, ATH11K_DBG_QMI,
+			   "failed to load calibration data from nvmem-cell: %d, try file next\n",
+			   ret);
 
 		/* cal-<bus>-<id>.bin */
 		snprintf(filename, sizeof(filename), "cal-%s-%s.bin",
@@ -2490,6 +2531,7 @@ static int ath11k_qmi_load_bdf_qmi(struct ath11k_base *ab,
 		tmp = fw_entry->data;
 	}
 
+load_caldata:
 	ret = ath11k_qmi_load_file_target_mem(ab, tmp, fw_size, file_type);
 	if (ret < 0) {
 		ath11k_warn(ab, "qmi failed to load caldata\n");
@@ -2499,9 +2541,9 @@ static int ath11k_qmi_load_bdf_qmi(struct ath11k_base *ab,
 	ath11k_dbg(ab, ATH11K_DBG_QMI, "caldata type: %u\n", file_type);
 
 out_qmi_cal:
-	if (!ab->qmi.target.eeprom_caldata)
-		release_firmware(fw_entry);
+	release_firmware(fw_entry);
 out:
+	kfree(caldata);
 	ath11k_core_free_bdf(ab, &bd);
 	ath11k_dbg(ab, ATH11K_DBG_QMI, "BDF download sequence completed\n");
 
-- 
2.53.0


