Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398581;
	b=icmiq9NDuyydFc+g2mRQaz98xN1+rlUgKY4QIJqwG1Riel4uzGUmapY/+zeZFQhA5miA
	 p8CbxSAfMQ9+pKke3u5043uyNaAKlb2ItzfAhMImMK9s2NznVWcqLAz7yjmaKGBEdwPbN
	 z/jqrW/ugRXHtGEtUF/8KMwNgXaYFF4/528GNQDccL/dzb0J8xWf0tpXZcp8SrmZfgZeU
	 pbgHymc01TliJdrLlCznKYnNMPirjqva+LGDfj8iDrEO3PZxi3XZ2HiHkdVA8RxgOOy26
	 c4WT7OsqpYAc2TYiTw9C8SqIDfIhX50GlrtKTQGf9kReeZFg2XP/dF4UqzBjYTu+JSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398581;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=wmbbOSbQM3Bl+Bb2b6b8vpXHZnZCLtjQB57T5sCTUYE=;
	b=iWeRVeef+oKQ1sqQnXJ7aupsBuKqjFz/YmSRgd+n5hRm4ixl3lWqqULqaxJYRoVnOjFZ
	 lEvoHtgxMe3hbTTDAQ4ZWIR7jljJkRssuLtS+zSIs9hTxQGxRIz68FuPl0NTN2N11trNp
	 53sl8XFX+0VGOyX2yrRl/4EfFtDrxo6pKefHOwr7Hpd5mx8GOX98xiUPXGgppiolmvkjf
	 3PeyxXKOJzEWZbzDYsUFsc0i6ih7XE3vd9aCazg0c/vuug2qiJyn39EeU7xLqDmW7d4Ub
	 ZXi73KVf6dDiROS8EkQogiusCh7YHBS/ygWVvJuPyt5MerEpo7XAGSajEMkCLPfDJ2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZI1hrR6F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21207606A334;
	Fri,  4 Dec 2026 15:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZI1hrR6F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56C671F000C2;
	Fri,  4 Dec 2026 15:36:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398580;
	bh=wmbbOSbQM3Bl+Bb2b6b8vpXHZnZCLtjQB57T5sCTUYE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZI1hrR6F17lIn+rSDpN57MK/E5le/bmocS59LovQ2bks1JqiOQ8TkccXXT1wrsDv7
	 ieTD4sFksBK2UZiKQr+uHJQPvcznnSE2eMXdR7s+6o559Pn1vcsUudv9qJ9jFMbZ5x
	 U/zRF5BWdLPF1W/CrrL+zuNB7rld6aIcK9cpp7pl6/zRHH4xemKgC/4m8xEKmk9+BG
	 R/s34Mh79WBcRx7W+ro4k5P0QReMWvGfNl+cm4vWuy3paaEJ3PWC8kCMC6HvBYJ0Bl
	 FJEc4DqT8xn646lTIHSlHCFfe61Sf9ndRAjbBq3q6oR2a/6aaduiT3Vqm9aHxPNJru
	 MbDYRZKXhXbQA==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZVKb-00000007BHq-469z;
	Fri, 04 Dec 2026 15:36:18 +0000
From: Marc Zyngier <maz@kernel.org>
To: Oliver Upton <oupton@kernel.org>,
	Aashish Sharma <aashish@aashishsharma.net>
Cc: Wei-Lin Chang <weilin.chang@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Ricardo Koller <ricarkol@google.com>,
	Shaoqin Huang <shahuang@redhat.com>,
	Gavin Shan <gshan@redhat.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] KVM: arm64: Do not free split_page_cache in kvm_arch_flush_shadow_all()
Date: Fri,  4 Dec 2026 15:36:08 +0000
Message-ID: <179639847318.1420428.2204358328718716160.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130221638.3810805-1-aashish@aashishsharma.net>
References: <20261130221638.3810805-1-aashish@aashishsharma.net>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: oupton@kernel.org, aashish@aashishsharma.net, weilin.chang@arm.com, fuad.tabba@linux.dev, joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, ricarkol@google.com, shahuang@redhat.com, gshan@redhat.com, kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

On Mon, 30 Nov 2026 14:16:38 -0800, Aashish Sharma wrote:
> kvm_arch_flush_shadow_all() is called from the MMU notifier ->release()
> callback, which can run concurrently from __mmu_notifier_release() and
> mmu_notifier_unregister() when the last mm and KVM fd references are
> dropped at the same time. Calling kvm_uninit_stage2_mmu() there invokes
> kvm_mmu_free_memory_cache() without locking, which is not thread-safe
> and can double-free split_page_cache.
> 
> [...]

Applied to fixes, thanks!

[1/1] KVM: arm64: Do not free split_page_cache in kvm_arch_flush_shadow_all()
      commit: 69d2d6dede2d6e424c58d74031a2680994374b73

Cheers,

	M.
-- 
Without deviation from the norm, progress is not possible.


