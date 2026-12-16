Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B6F606A322
	for <ath11k@archiver.kernel.org>; Wed, 16 Dec 2026 16:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IRWIQdQY;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ex7afBzl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hC8wRLve
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AUY83pci4vfUKoND/wqforJNsjgm2u+36Q3Tba99rpM=; b=IRWIQdQYXeFuD3
	MzKmtjbLgmNh0HIC7qxikdDadcWWL9L8pH14/7bGABig0j0QfUb/HwaqHGaXJ3+uWAyvVs61CEQoh
	zmJ0FUxNMmBz8sMTvrDjqZ8GfpgPHxv4rKDFeR2ju6AQf6yLZ+DmnptuU4xdsIj4KhSOjVw6Xb5IN
	pPsdUu7pjOICcNwqCxpagfXg68ELvNtqV6trywrTQMLVdLgH4grx413ARjEhNrRK7NxbTpcZ6Exlj
	M1yVyUnZS8j/flkm7bTc8CrNz3PlDeFcKlHhKYIlToV6Hr9OQ7t8plp508mivNp+jNUbYzpl5SDog
	6ehM5s88sftGvr73b07w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrft-0000000EL8q-2mj0;
	Wed, 16 Dec 2026 16:16:17 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrfr-0000000EL8P-2Jkn
	for ath11k@lists.infradead.org;
	Wed, 16 Dec 2026 16:16:16 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFp5Sa3946788
	for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 16:16:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AUY83pci4vfUKoND/wqforJNsjgm2u+36Q3Tba99rpM=; b=Ex7afBzlm+zracIm
	wv1wQmnzCPTByCO9s89fUa23kFQqQJDQnilM0momcXorGQn5Mt+7PUr5EcyfFCZP
	39fNHvW04QTHtKBnUYAwq7zlo2WKa39XWpVZPbOTL9zPtDi/+pKW1uhrQyBA9QDm
	PpdZB/0hEFqmbZbaZfYUk41MjMXkUUoye0pK1wtBo/A9E7/B+jdYhkMOew85uFee
	oT/OQtG3HLv+m1PnDTR0uYXR9L86lxj/8uHjy+tjYUFuGundmL2iJxYksndd/lX1
	EOD3VzhGPEuKTVYZMQr4ssnL0aJJk20qGNAz81g6mcvKn9O8pm88/j2RDldb8Nf6
	wybL8g==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a9ykp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 16:16:14 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a603517dso222662eec.0
        for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 08:16:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797437774; cv=none;
        d=google.com; s=arc-20260327;
        b=aDy7SGZhZrkdwlkDsU7/hwzmuR0tcxe4dEl4+2uu7xibQK/sCgB0+Vm+P0S/GhwXMJ
         dKbylyo+6Lcz8XN+EpuzUYFEHN0t/UnWsORNWsFOsdBcUn4RDIF7ZpmskVgkUR4W0aKn
         tXsH/g4ADvAfv+Ep2nskHfvX/CsLvLZ5e7hl3JwDobWvWwadDw87fseWgEyw/ogKqSEN
         Ldje0GPM1Cm81J4/ne+EsIfk/DhkmCUmqcT6FH17x/f3k0Z4jBldWjz0FiLrQi2d8IB/
         vvjOq0cBZEN70wsjOh5OzjePynPsl8EQHR4Aw2pYenOCmo6hxxo2KQTYUmAKDsM8v8QF
         KIDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AUY83pci4vfUKoND/wqforJNsjgm2u+36Q3Tba99rpM=;
        fh=9nnmisQvVFoG5jEbXEsyFayYOyx0VCxk03P6hQCyBBk=;
        b=j61TnYijXGnOkDvChhDy/sCXFsS+tk+iIwwgJ1kSUeX7Us3gIqteIxrWGN16Vv1M6x
         86Gq0OZXqePmsvk157n1W1pRxr5Hhm38nWCAFle1mFhRludHdh5pNhEAuHHXUv0t6KqZ
         48GgHd4fDB9twIKoiqk9eHaZc1mg3AndQ4RkX+7LZS6EA+BafPTCDT8RuVPrcb61RbG9
         hBDjhs82jG2bY/4TxjkpaONsJOEIQQJvyCQMX4Sieum5IXN5nyxgBuwQkjEo3zFxk7uc
         sS7YqORNPYROO0uOX5cN+kFvmsxjF4umHig0Rzvk+1TQAM46AFODnZokIEXHTEhaMN9A
         Q4/w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797437774; x=1798042574; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AUY83pci4vfUKoND/wqforJNsjgm2u+36Q3Tba99rpM=;
        b=hC8wRLveH2HP0HjjKLsFP1Euax+zxof3JgKNotOAO6HYiFJKdLlydUkatkzB3d3fz+
         FyqGsUKshDgs3m4+RmJagem0ZmfuK1uNwS1dQLthO3oqijfPddjOSMgVDWJ3U5gzmTYF
         wKfQFQEXyYQ25nlypPOerhAugFjhk1j7jX1EoTvgS6ErDN1vWp5mbhxjBa1hD1b5ZPHZ
         nyQxEKT2tOd+70crgDf6Su/paq9fR+zI6pRZ4EMig9Pf3XMmCTcx5QzCjIC7tS+5ZqYz
         sNz+aSH1bEdncaZgt7/cmpUotRdla1HTk/WkOM7S8e8YIfohg4eDnTnwLpIxuJZ8birD
         EfJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437774; x=1798042574;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AUY83pci4vfUKoND/wqforJNsjgm2u+36Q3Tba99rpM=;
        b=JaXAcl0rDLsE67Is1xpVz15HXYJqSY+E54KTrvyqUwR1B8cpli47h4EPHb512iS3bl
         txwRty3D1j8ypEp+zJsOJXFPkE4HVNZTrrY45BRZY1DCRVA9h9DfSojT1kYIE+CSoPV1
         7gYWV3avyeLhXFTNJSwZ/0Jdo6b61psnODk+yBLO0HIMpru+FT8vV4RBgi8/eMDaZKYF
         skkIuWyGrFZT4RejstJMofzC6rOr/YN1mw/ONgDvnwRL9WmAf9G0DJmfk6kt34CCiuQb
         wU3Nn9El+el287Wq0qPSsgJlN1+xq+t7D3x7AQkx8rGt/GIHHzWDg9t1McXrqwhX7DVv
         kMSQ==
X-Forwarded-Encrypted: i=1; AL+hErGh8dQuUJy751qFdQKWVpm3d8YecY8qnDd/bI8yZ8vxatSQ+HnYI6FkGnhl5vWOJi7En0vH+qA=@lists.infradead.org
X-Gm-Message-State: AB4q+uFp3CB4IETHC5oS8RJ+tiM59IGw31QGmijoFz6DoO2Rz1TtRxWr
	/jGAH/oDRY5DmRf19IVEYKdOG3J+3isMQPOjpnuBvcR9CqbuGTuwyPONlmUfLwA9uPYKLZXnye7
	Qw2trBNpzE/3O+eaRuZWOr9w/5t8c4tmWkh0IUkouD7aPHgL86uI8S1P7146asZ9360ccV9z8Kt
	bFjGNSAQgwBaYea4WQAJP+pzppRXYnABMVGAHHtB4=
X-Gm-Gg: AZFdTZcqMbDiS4NsTkeT7WojDjPVSkvvnDt6LRjFJeRRd+07Z7zFxF0wRakHF6EEXtm
	Gd4mb4Aa4XHdHeV1MAlIV0U749ZHJ9+aPGrA6ZIx1bOoo1qGQYsNLAEBogt9g1g1ei7de3gLPow
	mZIZ1AZb2gBE1zMRyCxe0LsEtnnpZhGZIGFN1vIWRw3ZEWsd3FOvzwsuhEdATSvAmrFHOJfEZOA
	hXfWwkJDOC9olqUgyaFQlTSLCRy
X-Received: by 2002:a05:7301:6910:b0:386:a8e0:ac22 with SMTP id 5a478bee46e88-38a53f47a88mr4253155eec.0.1797437773589;
        Wed, 16 Dec 2026 08:16:13 -0800 (PST)
X-Received: by 2002:a05:7301:6910:b0:386:a8e0:ac22 with SMTP id
 5a478bee46e88-38a53f47a88mr4253125eec.0.1797437772852; Wed, 16 Dec 2026
 08:16:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261018171803.1545946-1-julius@bairaktaris.de>
In-Reply-To: <20261018171803.1545946-1-julius@bairaktaris.de>
From: Tamizh Raja <tamizh.raja@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 21:46:01 +0530
X-Gm-Features: Aa3M54orp_r4M9OXcmI8RB-wPv33J4CS0gm-ixJH_JLvwl9ilQHL_XujSnNGz0M
Message-ID: <CABkEBKZ7JVGGJX_3w3UURwojdL-afTWn80xPypBr=MkhVhA=vw@mail.gmail.com>
Subject: Re: [PATCH ath-next] wifi: ath11k: report TX retries in station statistics
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath11k@lists.infradead.org, linux-kernel@vger.kernel.org,
        baochen.qiang@oss.qualcomm.com, rameshkumar.sundaram@oss.qualcomm.com,
        john@phrozen.org, kvalo@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b22b94e cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=RHWpWO8wlzsXRCjxs6AA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: l07T60mOq5d_foKArfSdYcPBQgaZrpFw
X-Proofpoint-GUID: l07T60mOq5d_foKArfSdYcPBQgaZrpFw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfXw8Bpm+qH5i1X
 Z0Xgjxrs/rfKACp8lrZYgTD13CFQYhXp9k6giu/30sC0F3h8Ce0mz8mQQP9YEmGQ+ThVKoNWfub
 nsfg9IVS4DLsTjRxpAMR4UqpR/tL9oI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX7DH1OXPnYnC0
 5FXK9SS+uLvATRr4fpbaPEhhF1ShMqxVH8WbXE5ESmBxtQ3uFaPegh8QuH2y35f6R8cI93ntvNn
 sIlAsYxzWlvA+dtXe6wHwDSFGdDA+ZrNajk0D30saUuizX73nqxth1AV+gucIQXUTuQFJkAlkkx
 W6KyLnGlf7CC3u4roq/DvQSia4xHkwnYh+7N+hQsksyJzelkZjFfJDylk8ORfE3i/t6VVy5o+ZR
 nPgNoNJjNmVvq9ovQ4x6pDqE5q8aLWlRjpbBI+9+ZkwNGE4qTnLtnGsKaDxnMtslazP67Q8pZxm
 SJX0iRBeoZCmnvcEd3yT90x5APQ3Qa0Io+9/BOAAu/SQgQPPDwS7ReRsXZOtd77QiueJeJJVmOo
 FdW9w1X9dZwFAWi5PDJjH+Pmz07S10Qnuyy782vH8aVfgj2sysgWmDnBWNGzCZCiPGgV+vxNYCi
 jbsm92qLaUTJ+vw2elw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160064
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_081615_597476_4AA95513 
X-CRM114-Status: GOOD (  18.95  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Oct 18, 2026 at 10:48=E2=80=AFPM Julius Bairaktaris
<julius@bairaktaris.de> wrote:
>
> ath11k does not fill NL80211_STA_INFO_TX_RETRIES, and mac80211's TX
> status accounting leaves it at zero because the driver reports no
> per-rate try counts. The HTT PPDU statistics carry the MPDUs tried and
> acknowledged per user. Report the unacknowledged MPDUs per station as TX
> retries and leave TX failures to mac80211. Over 6 runs of 30 s the
> station's TX retries track the firmware's pdev mpdu_requeued counter to
> within 57 MPDUs.
>
> Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1
>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
> ---
>  drivers/net/wireless/ath/ath11k/core.h  | 1 +
>  drivers/net/wireless/ath/ath11k/dp_rx.c | 5 +++++
>  drivers/net/wireless/ath/ath11k/mac.c   | 3 +++
>  3 files changed, 9 insertions(+)
>
> diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireles=
s/ath/ath11k/core.h
> index a0d725923e..f7ba888b61 100644
> --- a/drivers/net/wireless/ath/ath11k/core.h
> +++ b/drivers/net/wireless/ath/ath11k/core.h
> @@ -556,6 +556,7 @@ struct ath11k_sta {
>         struct rate_info last_txrate;
>         u64 rx_duration;
>         u64 tx_duration;
> +       u32 tx_retries;
>         u8 rssi_comb;
>         struct ewma_avg_rssi avg_rssi;
>         s8 rssi_beacon;
> diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wirele=
ss/ath/ath11k/dp_rx.c
> index 6d95f7b343..726a9fc807 100644
> --- a/drivers/net/wireless/ath/ath11k/dp_rx.c
> +++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
> @@ -1454,6 +1454,11 @@ ath11k_update_per_peer_tx_stats(struct ath11k *ar,
>         sta =3D peer->sta;
>         arsta =3D ath11k_sta_to_arsta(sta);
>
> +       if (usr_stats->cmpltn_cmn.mpdu_tried >
> +           usr_stats->cmpltn_cmn.mpdu_success)
> +               arsta->tx_retries +=3D usr_stats->cmpltn_cmn.mpdu_tried -
> +                                    usr_stats->cmpltn_cmn.mpdu_success;
> +
>         memset(&arsta->txrate, 0, sizeof(arsta->txrate));
>
>         switch (flags) {
> diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless=
/ath/ath11k/mac.c
> index 1a237adaa3..066a503d76 100644
> --- a/drivers/net/wireless/ath/ath11k/mac.c
> +++ b/drivers/net/wireless/ath/ath11k/mac.c
> @@ -9435,6 +9435,9 @@ static void ath11k_mac_op_sta_statistics(struct iee=
e80211_hw *hw,
>         sinfo->tx_duration =3D arsta->tx_duration;
>         sinfo->filled |=3D BIT_ULL(NL80211_STA_INFO_TX_DURATION);
>
> +       sinfo->tx_retries =3D arsta->tx_retries;
> +       sinfo->filled |=3D BIT_ULL(NL80211_STA_INFO_TX_RETRIES);
> +
>         if (arsta->txrate.legacy || arsta->txrate.nss) {
>                 if (arsta->txrate.legacy) {
>                         sinfo->txrate.legacy =3D arsta->txrate.legacy;
> --
> 2.53.0
>
>

Change LGTM
--=20
- Tamizh.

