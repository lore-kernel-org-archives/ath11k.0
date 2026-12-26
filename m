Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DBDD606A31A
	for <ath11k@archiver.kernel.org>; Sat, 26 Dec 2026 09:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NmRtaUIp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z6+eVhq5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Date:Message-ID
	:Subject:To:From:MIME-Version:Reply-To:Cc:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6lXsg93sjM5lcccqaTJuU8md1Y47fk/Z2TKbQ/7Z0sU=; b=NmRtaUIpcT9FiPqWlMa3kb+gXK
	1KhxvSVOCFeDYbtqPzHAElR7dTnAiWtqPmlluZ8NLk5Y+NsE55FZWBCz7NKCXdlUqkWTgA/bAtEGg
	f+glQunJe/46W75Bx79T+O4walltsKfE7RGWdlh9SKCKLDvxIbWFpN8NqI9GeP1+oiqocGYaF6Ens
	hmTgJ0z5FxMOc9c3qS5nVidcQOUjxuwt5tqojrlGME34IW9US7ZXfeukxn6pLCXLmNaHFTv4mNExH
	qju3RhiOcDapKdkQ+lREXyUc1ie/6JEG/02CMTtjfgC2bwwbhuhKNdD+ZRNXjXDvT0VVPDZwuyL2l
	ro52jVMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhO3p-0000000HGUx-1Q0y;
	Sat, 26 Dec 2026 09:27:33 +0000
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhO3m-0000000HGUa-2ghf
	for ath11k@lists.infradead.org;
	Sat, 26 Dec 2026 09:27:32 +0000
Received: by mail-lj1-x229.google.com with SMTP id 38308e7fff4ca-3c48b25e077so21358181fa.3
        for <ath11k@lists.infradead.org>; Sat, 26 Dec 2026 01:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798277248; x=1798882048; darn=lists.infradead.org;
        h=content-type:date:message-id:subject:to:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6lXsg93sjM5lcccqaTJuU8md1Y47fk/Z2TKbQ/7Z0sU=;
        b=Z6+eVhq5O5cSS6H2nvPYwKdtXr3fMu/N5X3M7732LG3KxvSnBQATZ8CrYJ5eHeshgz
         ADK2/mImVFsHq/lpv/z2yJBnRbrljjDuIBZCfAsJTkaQBmIEIfWomKrGfpt1ryn5NyZK
         nWX/4p5Bcw8zMfsEmZlQm+E0LfRzpYkHhlxMncUf6ushaeFU5+ZpUPgWtSJDZXxuOH2U
         xp9cTXxpq4oB39//wJZsyWNm28qqOAsocq1X5gYnWs0dhvdJoXrU9IwJa3qb2NN6AmLN
         Qr1OPefHbdncEzFq3tl06hVKwNUD4IoQLkOhVF6xvKZ2ykL3Hfowz0gD6s6j1FrGFZqq
         ISzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798277248; x=1798882048;
        h=content-type:date:message-id:subject:to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6lXsg93sjM5lcccqaTJuU8md1Y47fk/Z2TKbQ/7Z0sU=;
        b=l//D+FQUKf4WR5hdg9J0pxf2WPrSs4G8XUDlB4JZ5MCiyBmzq9cnv8gKAVFkT6oxaC
         xuBgCuiHApzQ2rXXowRO5Dy2quEOpEQWvsVLvaL846MKrAFUIPS6bvjdKShHbkH209zK
         G1IuuU19OruDISi05CIl993Xr4eChP/Z2PPe8XPNyTnlJ/pwzifdtTUaQJFqJVsQ6u9X
         DcaRzfAj1qTWjrPNv5NlZlCkj5Ujb+ikWUtJLS15bsaSnt9H9Nn0xo8RTmrdSw+cbwXh
         oMS9c2UycMwf0i9X+FzIhfmKCJPy0KCKlX3cCWp2yuYnHctuGylPKdyh53/Lfjt6cuy/
         WTMQ==
X-Gm-Message-State: AB4q+uFQMCpJzyMgjS1phLX1ZAbT0yJJS5ENWsmzk4Kyz18ruVjy7tdE
	s8d/8HYz5H5BPMmSDcZdDel+SQVZlMBV34zNVrolKUV6AM8+KX4xhVOABqJIf0MM
X-Gm-Gg: AZFdTZfAoFmjOEpxetilaLgJoQ7f+MPo/5MLcRnz6h+uHkoA30CxGsn5AmekQUPfbft
	q5RUbwCvfTCXi4Y1yUQf7pEBL88WnxBk25gK94YhCws1mqMs6yDNbCPdOECuM0W2HTGFuSvrm+8
	3samFiLB8zsLuAgRxYoVfja493VqUmY2vULIM+FN77caQknchCZE7dWkkCJyi+By8bKd69LAoUO
	abnAoO8CJYRK+aigLu1zpuYIpm0vybdxPHs0kHAkhfr1nVJgGG1VqezAwt//4c33cLu7+fpRgLM
	968KRw7an26QiVA5wprAYIgVtAB17q+ilA3r0eCs+DzzL6mo4nomQn7O62AZhkjN2a1mgS2jN3+
	SeqkfvAUZ+IQehK4xLlq1LX/vc6ZLUUuYFt8W9lUfIMUJ1fgBEvYrPYmxkqF6nVMnHK6wyrCQLO
	5Gknfh8fZIoI7wxWDTG8t6Uy00cDaec9rWWUQCy5E/jg5vclDnGE2yDg6ptXCrgNfhxDACMcBT0
	SoCvTokGYve5j08kOeP7vGbDkh0DvK0v+npVljEueU89J5MY+XfW1oXW3lDBF7XyY02sKg30lpj
	2k1AKNnSZDuVncFalFWRlPgyK+4DrKJbUfkRxQNFLiKOqQRAZw==
X-Received: by 2002:a2e:9a10:0:b0:3b0:2508:20bc with SMTP id 38308e7fff4ca-3c254233834mr32001521fa.15.1798277247696;
        Sat, 26 Dec 2026 01:27:27 -0800 (PST)
Received: from hermes ([213.109.232.210])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27a942sm49378231fa.15.2026.12.26.01.27.26
        for <ath11k@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:27:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: "Hermes" <hermes.skcc321@gmail.com>
To: <ath11k@lists.infradead.org>
Subject: ath11k: IPQ5018/QCN6122 firmware reports NO11AX for UA
Message-ID: <18f4c3a0c70fa7de.76faa6a5a0dde9fc.d39ee7bbe620f50c@hermes>
Date: Sat, 26 Dec 2026 09:27:26 +0000
Content-Type: multipart/mixed; 
	boundary="18f4c3a0c70fc576_c1edc120af4f5731_760c7dc36e99c9ac"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_012730_717147_5A36217A 
X-CRM114-Status: UNSURE (   7.46  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 0.3 (/)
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,LOCALPART_IN_SUBJECT,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--18f4c3a0c70fc576_c1edc120af4f5731_760c7dc36e99c9ac
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hi ath11k maintainers,

This report was prepared by an automated assistant on behalf of skcc321. Cou=
ld Qualcomm confirm whether the `UA` restriction below is intentional for th=
is firmware? If it is outdated, is there a supported updated IPQ5018/QCN6122=
 firmware set, or a preferred place to file the request?

**MEASURED =E2=80=94** On a Xiaomi AX3000 (RA80) running an OpenWrt RAM imag=
e (Linux 6.12.122, ath11k backports v6.18.67), both radios reported `WLAN.HK=
.2.7.0.1-01744-QCAHKSWPL_SILICONZ-1` (build timestamp `2022-08-04 13:28`). W=
ith the firmware and board data unchanged, we logged `phybitmap` immediately=
 after WMI event decoding and before the driver's regulatory handler. We lef=
t all AP interfaces down. `US` was the firmware's initial event; `iw reg set=
 UA`, `DE`, `LV`, then `UA` again requested the subsequent events in the sam=
e boot.

| Country | IPQ5018 (CC) | QCN6122 (CC_EXT) | WMI status, both |
|---|---:|---:|---:|
| US (initial) | `0x00000000` | `0x00000000` | `0` |
| UA (both requests) | `0x00000020` | `0x00000020` | `0` |
| DE | `0x00000000` | `0x00000000` | `0` |
| LV | `0x00000000` | `0x00000000` | `0` |

**FROM-SOURCE =E2=80=94** The WMI parsers copy the bitmap from the event.[17=
] Bit 5 is `ATH11K_REG_PHY_BITMAP_NO11AX`, which ath11k maps to `NL80211_RRF=
_NO_HE`.[16][8] **MEASURED =E2=80=94** Under `UA`, `iw reg get` showed `NO-H=
E` on all eight rules across the two self-managed radios, but not on the glo=
bal `UA` rules. The attached log-only patch adds a `pr_info()` in `ath11k_re=
g_chan_list_event()` so the observation can be repeated. No driver regulator=
y logic, firmware, or board data was overridden, and no on-air HE test was p=
erformed in this capture.

**FROM-SOURCE =E2=80=94** Ukraine's NCEC decision No. 485 of 21 October 2026=
, =E2=80=9C=D0=9F=D1=80=D0=BE =D0=B2=D0=BD=D0=B5=D1=81=D0=B5=D0=BD=D0=BD=D1=
=8F =D0=B7=D0=BC=D1=96=D0=BD =D0=B4=D0=BE =D1=80=D1=96=D1=88=D0=B5=D0=BD=D0=
=BD=D1=8F =D0=9D=D0=9A=D0=95=D0=9A =D0=B2=D1=96=D0=B4 12.02.2025 =E2=84=96 8=
1,=E2=80=9D updates the published conditions.[1] Its annex (RI 25-6-3, pp. 1=
6=E2=80=9317, items 3, 7, 8 and 11) expressly names 802.11ax for terminal-ty=
pe Wi-Fi APs in 5470=E2=80=935670 and 5670=E2=80=935725 MHz, with up to 100 =
mW EIRP for 802.11n/ac/ax.[2] Conditions include indoor-only installation, D=
FS per ETSI EN 301 893 V2.1.1 or later, and no interference to weather radar=
s.[2] This profile does not address the 2.4 GHz result and is not a claim of=
 device certification or a request to enable all UA channels.

**FROM-SOURCE =E2=80=94** OpenWrt's `ath11k-firmware-ipq5018-qcn6122` still =
selects `01744` for the paired package.[18] **NOT VERIFIED =E2=80=94** We ha=
ve not identified or tested a newer supported firmware set for this hardware=
.

Thanks,
skcc321

## Sources

[1] https://nkek.gov.ua/npas/485-21-10-2026
[2] https://nkek.gov.ua/static-objects/nkek/uploads/public/6ad/733/5a6/6ad73=
35a6b555873215965.pdf
[8] https://raw.githubusercontent.com/torvalds/linux/master/drivers/net/wire=
less/ath/ath11k/reg.c
[16] https://raw.githubusercontent.com/torvalds/linux/master/drivers/net/wir=
eless/ath/ath11k/reg.h
[17] https://raw.githubusercontent.com/torvalds/linux/master/drivers/net/wir=
eless/ath/ath11k/wmi.c
[18] https://github.com/openwrt/openwrt/blob/main/package/firmware/ath11k-fi=
rmware/Makefile


--18f4c3a0c70fc576_c1edc120af4f5731_760c7dc36e99c9ac
Content-Type: text/plain; name="log-only-wmi.patch"
Content-Disposition: attachment; filename="log-only-wmi.patch"
Content-Transfer-Encoding: quoted-printable

--- a/drivers/net/wireless/ath/ath11k/wmi.c=0A+++ b/drivers/net/wireless/ath=
/ath11k/wmi.c=0A@@ -7235,6 +7235,15 @@=0A 		goto mem_free;=0A 	}=0A =0A+	pr_=
info("[UAHE-RO] %s ev=3D%s alpha2=3D%c%c status=3D%d dfs=3D%d phybitmap=3D0x=
%08x NO11AX(bit5)=3D%u num_phy=3D%u phy_id=3D%u ctry=3D%u dmn=3D0x%x n2=3D%u=
 n5=3D%u ext=3D%d\n",=0A+		dev_name(ab->dev), id =3D=3D WMI_REG_CHAN_LIST_CC=
_ID ? "cc" : "cc_ext",=0A+		reg_info->alpha2[0], reg_info->alpha2[1], reg_in=
fo->status_code,=0A+		reg_info->dfs_region, reg_info->phybitmap,=0A+		!!(reg=
_info->phybitmap & BIT(5)), reg_info->num_phy,=0A+		reg_info->phy_id, reg_in=
fo->ctry_code, reg_info->reg_dmn_pair,=0A+		reg_info->num_2ghz_reg_rules, re=
g_info->num_5ghz_reg_rules,=0A+		reg_info->is_ext_reg_event);=0A+=0A 	ret =
=3D ath11k_reg_handle_chan_list(ab, reg_info, IEEE80211_REG_UNSET_AP);=0A 	i=
f (ret) {=0A 		ath11k_warn(ab, "failed to process regulatory info %d\n", ret=
);=0A
--18f4c3a0c70fc576_c1edc120af4f5731_760c7dc36e99c9ac--


