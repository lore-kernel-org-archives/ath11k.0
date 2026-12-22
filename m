Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 316A2606A336
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 20:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3JCWUizi;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=B0Aiqw5G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ixfwzF+XLgSK6SUPNRawromacKjPbK2rS9lKmmsO1VI=; b=3JCWUiziZGcb3J
	RZlvi+rNh6TAqLLK6V6ychIJ7EdR1noDV/gNcCd7FJNzhztDAmera5XxuX1RaUPXH8sQuXXOeCCTk
	Jj2aju35y9TpehphuX5ybiwD0Ne/aUjp6r1YZQW5h6XnhEZiyzSPLn04nor8psbty3Wsiy3pRwoUB
	qpzBL1l7PHO1jq+wiSCd5vegG1DvvGZ1fKho6kmdYjYkWa/qVKw8vBb//7mkOXG9TGV9a1JJ3HHhj
	ZzN6ofXX36fE7vGek4oUw5a/wt9hNB0WXzJFXP0uDTml8OOLyOQMqD0NmpzXZGGGscxt1WqWjy7Jn
	Z91mITW89t5m4rgQcntQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6YF-0000000BUQB-3L4m;
	Tue, 22 Dec 2026 20:33:39 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6YC-0000000BUMq-488M
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 20:33:38 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c566cf8359cso200038166b.0
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 12:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797971615; x=1798576415; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ixfwzF+XLgSK6SUPNRawromacKjPbK2rS9lKmmsO1VI=;
        b=B0Aiqw5GokSvrURJaG/vfDtqbki3BuFFelCSOLYIQtpgz2eKJz0GUgR/Wtxz2hf/bj
         57qCnzeD6EF8+sFcxQ4exY8+omdrtNcxqYfR6BoBLQ86dIxVN+otvI5q2erg+s6NjqTc
         jlgS3Ge7v61jQDUYAKLlPnWhv+0OVsVf46/Jqk9AZqwoITXaAfvo/rFIP6QrGKJCqLf/
         zqyNQAV1CVgRBZXADIaIzeTu88WgTohZAHYBQR4DLDshD0RWjQHlhMX5PyRW4FiNIS6l
         XESeKlBuHKbUoDdvGp3ZqPGn5RDtdJxyEX/776CQKIotRcvjiv7wCnuInp68FcXuT1BZ
         5ygw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971615; x=1798576415;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ixfwzF+XLgSK6SUPNRawromacKjPbK2rS9lKmmsO1VI=;
        b=Chv0bbbGXGAsm17VSjF2UzR8ajIuYd9Ipt2xaZLHOlFre6EcQppVp5UrBbQ5GH5Yfs
         wAtggjQa2PGbvohqr3oFMNwfJO7cK1UpsIwvEYamsynD6EqAqmISnFVapxqonRzA6ZBu
         OeGYxv9+ojKhKFd14g5I+UjRx3Vstb21Cod1evMMRQWQrpwmTSy5f+7CEk2f3Qmha4IO
         X+AmAMq/v70wYkBuiAMWoo/8va9aGBuI9by2IBa4r5IkRPUo+Mjlco+J+vjbIUfbAKSp
         TDLZ0ukTvD8T2NP6fJ730I5YKXuF4yB31XKn6Lwc5XDzkC7jCz/xcBO2fcQbhXA/XoKS
         0hOQ==
X-Forwarded-Encrypted: i=1; AL+hErFDNSwerv/VBsdTgspFx2nC5BisSZVPM0Zer2ERX9OIB2n8vMk2xKXdG17a9SwncBHkyzsPo4g=@lists.infradead.org
X-Gm-Message-State: AB4q+uHV1wM7GjuhKBHmPubnGAq7eNPg2AM9Hgcn4QF7MeJcJ1jb9uXU
	BH6esN9ho0gmckskaGrFilQREX1GobLMhEVgcRR1ygVXnFpqB0eSlrjL0qWDuoDMOQ==
X-Gm-Gg: AZFdTZeMVhgBKbompMrzf3H4mpjuIyHU6zB6W/UrhnuumZwHg4V1XhzzojBW1s4ZKju
	43pe1ZEL2HSYxACcuRLaqmxbGbKvrBpipO7SAlLzPRdH/nu8YQ9D/OuYKVzg63EwTwS2L4mVxlg
	wNC7l8IBH8mNKpYmAqRRAzGNzGj++pnY+4zayEeAFHy427XPXjgx5gaCaTQu2dksLIZHSCP0Zo8
	W9qbmMFGQvxDqM3o84LrIs7kvGLDscCpzd7+lMqEtiJrYKb/kyKxg/qtDmvMkhPxsA4R9FRYxg+
	2pfSWfFh7kTISC77qGlAo39svcClKuc4hiCTXdhB3Abl5tGr/qI1pEqsZ6bbnzTLNwbge2rV8FU
	nrsh7dWif8sUi4Y4Zjnz102F2pZKXbbMhfvp3PfhyiZLkolkWUQQfHUwfUGrPlwj4kAUtq0sMMb
	rnY4fPr51NKeDniQqZ+dPAqHVD0n5KNd3uwSvlC7HdAWgZvbfKUxDGNJiWKfgt2lOpKpPzMM5Y5
	b4RP5oAUAPq203LP5JKr3wSfnTEsPWmdMdBW0uzBS5XjjWoaSKcptvwNCY/axaUSVTFC3W8oWgx
	Q6SspZKRU3kA+6o/JNO6ZmeinLDvQh1jkHrP/x06RNUoh8aTOysvNvH+gFXKrmr5oL/cTVasg3D
	+EqXIX0p/NLj5EHq7s98uJLu28wB3ja1rnDGd2VEI3mz1klurM1NMsqFcnsQiG/l8oc3rsvzJg8
	D3/b2L8KbYOkaAkGcWDm/2k5QkFr0uEtdJcIj8Nie00UlP11zqPWeTpR5JZeRAXVSH4JyqT0NUb
	a4+QW0RrSxih2JH88SEurDbkbqEjRqTu5AWaO0GR0EIV/5n8N80pKd6DaMXSq5WyBiUo2MikH/j
	4q3rkyzHTdI2niBu5gVNZ6XrF/3GArMkcjLHoYQx8lsp10XGozxj
X-Received: by 2002:a17:907:9610:b0:c40:b59:f with SMTP id a640c23a62f3a-c59ea92f4c7mr197286866b.47.1797971615304;
        Tue, 22 Dec 2026 12:33:35 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632c41sm272450066b.52.2026.12.22.12.33.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:33:34 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Semih Baskan <strst.gs@gmail.com>,
	John Crispin <john@phrozen.org>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>
Subject: [PATCH ath-next v2 3/3] wifi: ath11k: select the hardware mode by machine compatible
Date: Tue, 22 Dec 2026 21:33:27 +0100
Message-ID: <20261222203328.2715260-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222203328.2715260-1-julius@bairaktaris.de>
References: <20261222203328.2715260-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_123337_085658_EF445DCF 
X-CRM114-Status: GOOD (  21.84  )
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

ath11k always uses the highest priority hardware mode the firmware
advertises. On the Zyxel NBG7815 (IPQ8074) the firmware advertises DBS
with phy_id_map 0x3 and DBS+SBS with phy_id_map 0x7, and ath11k takes
DBS+SBS: three radios, with the eight 5 GHz chains split between a low
and a high band radio, neither with a 160 MHz channel width. Zyxel
specifies the board with one 8x8 5 GHz radio and 20/40/80/160 MHz in its
datasheet (Link: below), which is what DBS gives.

What the firmware reports does not tell the two apart: with the board
data OpenWrt ships it advertises both modes, and both run on the board.
The default_dbs_hw_mode_index of the service ready event does not name
it either: it is 0 on the NBG7815 and on a Xiaomi AX3600. Qualcomm's
qcacld-3.0 compares that value with the hw_mode_id of the firmware's MAC
PHY capabilities (wma_get_rx_chainmask()), and as a mode ID 0 is
WMI_HOST_HW_MODE_SINGLE, which neither firmware advertises. Which one
the board uses is the vendor's choice, so list it per board.

Add a table of hardware revision, machine compatible and hardware mode,
like ath11k_core_usecase_firmware_table[], with one entry that selects
DBS for the NBG7815. If the firmware advertises the mode of the matching
entry, use it; otherwise warn with the modes it does advertise and keep
the default. Boards without an entry are not affected. The NBG7815
device tree is in OpenWrt, not in mainline.

On the NBG7815 this gives two radios, the 5 GHz one with all eight
chains and 160 MHz, at the first boot, after a Wi-Fi restart and after a
reboot. A 160 MHz AP linked a 2x2 HE client at HE-MCS 11, and iperf3
from the router to the client gave 1.63 Gbit/s with 4 streams (one 20 s
run).

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Link: https://download.zyxel.com/Armor_G5_(NBG7815)/datasheet/Armor%20G5%20(NBG7815)_4.pdf
Co-developed-by: Semih Baskan <strst.gs@gmail.com>
Signed-off-by: Semih Baskan <strst.gs@gmail.com>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c | 30 ++++++++++++++++++++++++++
 drivers/net/wireless/ath/ath11k/core.h |  2 ++
 drivers/net/wireless/ath/ath11k/wmi.c  | 20 ++++++++++++++---
 3 files changed, 49 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index b58dce1332449..c481aa1e022c3 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -1074,6 +1074,36 @@ const char *ath11k_core_get_usecase_firmware(struct ath11k_base *ab)
 }
 EXPORT_SYMBOL(ath11k_core_get_usecase_firmware);
 
+static const struct __ath11k_core_board_hw_mode_table {
+	u32 hw_rev;
+	const char *compatible;
+	enum wmi_host_hw_mode_config_type hw_mode;
+} ath11k_core_board_hw_mode_table[] = {
+	{ ATH11K_HW_IPQ8074, "zyxel,nbg7815", WMI_HOST_HW_MODE_DBS },
+	{ /* Sentinel */ }
+};
+
+/**
+ * ath11k_core_get_board_hw_mode() - hardware mode the board is built for
+ * @ab: the device
+ *
+ * Return: the hardware mode listed for this device and machine, or
+ * %WMI_HOST_HW_MODE_MAX if none is listed.
+ */
+enum wmi_host_hw_mode_config_type
+ath11k_core_get_board_hw_mode(struct ath11k_base *ab)
+{
+	const struct __ath11k_core_board_hw_mode_table *entry;
+
+	for (entry = ath11k_core_board_hw_mode_table; entry->compatible; entry++) {
+		if (ab->hw_rev == entry->hw_rev &&
+		    of_machine_is_compatible(entry->compatible))
+			return entry->hw_mode;
+	}
+
+	return WMI_HOST_HW_MODE_MAX;
+}
+
 void ath11k_fw_stats_pdevs_free(struct list_head *head)
 {
 	struct ath11k_fw_stats_pdev *i, *tmp;
diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..9d8764ea49458 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -1293,6 +1293,8 @@ bool ath11k_core_coldboot_cal_support(struct ath11k_base *ab);
 const struct firmware *ath11k_core_firmware_request(struct ath11k_base *ab,
 						    const char *filename);
 const char *ath11k_core_get_usecase_firmware(struct ath11k_base *ab);
+enum wmi_host_hw_mode_config_type
+ath11k_core_get_board_hw_mode(struct ath11k_base *ab);
 
 static inline const char *ath11k_scan_state_str(enum ath11k_scan_state state)
 {
diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 8dddba877aff1..3a152c4eddbda 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -4760,9 +4760,9 @@ static int ath11k_wmi_tlv_hw_mode_caps(struct ath11k_base *soc,
 				       u16 len, const void *ptr, void *data)
 {
 	struct wmi_tlv_svc_rdy_ext_parse *svc_rdy_ext = data;
-	struct wmi_hw_mode_capabilities *hw_mode_caps;
-	enum wmi_host_hw_mode_config_type mode, pref;
-	u32 i;
+	struct wmi_hw_mode_capabilities *hw_mode_caps, *board_caps = NULL;
+	enum wmi_host_hw_mode_config_type mode, pref, board_mode;
+	u32 i, modes = 0;
 	int ret;
 
 	svc_rdy_ext->n_hw_mode_caps = 0;
@@ -4776,6 +4776,8 @@ static int ath11k_wmi_tlv_hw_mode_caps(struct ath11k_base *soc,
 		return ret;
 	}
 
+	board_mode = ath11k_core_get_board_hw_mode(soc);
+
 	for (i = 0; i < svc_rdy_ext->n_hw_mode_caps; i++) {
 		hw_mode_caps = &svc_rdy_ext->hw_mode_caps[i];
 		mode = hw_mode_caps->hw_mode_id;
@@ -4783,6 +4785,10 @@ static int ath11k_wmi_tlv_hw_mode_caps(struct ath11k_base *soc,
 		if (mode >= WMI_HOST_HW_MODE_MAX)
 			continue;
 
+		modes |= BIT(mode);
+		if (mode == board_mode)
+			board_caps = hw_mode_caps;
+
 		pref = soc->wmi_ab.preferred_hw_mode;
 
 		if (ath11k_hw_mode_pri_map[mode] < ath11k_hw_mode_pri_map[pref]) {
@@ -4791,6 +4797,14 @@ static int ath11k_wmi_tlv_hw_mode_caps(struct ath11k_base *soc,
 		}
 	}
 
+	if (board_caps) {
+		svc_rdy_ext->pref_hw_mode_caps = *board_caps;
+		soc->wmi_ab.preferred_hw_mode = board_mode;
+	} else if (board_mode != WMI_HOST_HW_MODE_MAX) {
+		ath11k_warn(soc, "hw mode %d not supported (modes 0x%x), using %d\n",
+			    board_mode, modes, soc->wmi_ab.preferred_hw_mode);
+	}
+
 	ath11k_dbg(soc, ATH11K_DBG_WMI, "preferred_hw_mode:%d\n",
 		   soc->wmi_ab.preferred_hw_mode);
 	if (soc->wmi_ab.preferred_hw_mode == WMI_HOST_HW_MODE_MAX)
-- 
2.53.0


