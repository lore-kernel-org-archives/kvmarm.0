Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543405;
	b=oYqJCEW5T69flXRFjQQx7cZNPcyXimhkqfCcTzaENpSToOnIHEseDuyRFyavypUDFe98
	 lyrtYgZR9CXrR96F5QFzLCBKXE2zIJh9HVcNOnUdB1Uye2YhpnIbrtIUKKZ1W5Pc/g1KG
	 Ec6QXPZSQ+RRg+jlISgvHspI06JVmWw1iXI2dvJmkFV5u7Ip4rj28WL5WDFx1yISFfjuQ
	 Uiquj/U7OVbPsdr6URjJKYucglh6VHYQa+Tzi9eluCB/MoQn/mu7TcViO4k2o40jv9tEb
	 HgXZE7p/rGe96XQ535CncdHZ9c2AduvBzmt90mVu0tL2s1krexm5HmMQ2ZtNrJWFPyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mK1BJEjZHeJhfjidQPX51/cP04mL/MgCS2As9wHuJDA=;
	b=hOBXS315P6sJ5WSYmR1FNOVMavD7DDXlNO327Zm9658oRmpfiFfhv9q7DNgozvYuCwpG
	 ni9QRyIZd4xlJ0AGz7IZ3omsN0ExHks0B45foINTPQRv/QtQxqwnmzaxVYWjdj+nOsEKV
	 Bp3njN1IpUU/vF0ZiWMyA0th3jqoz328Lqc5rjXofUYGvDMohJ1GkXDDKk87mI+Oe7sU0
	 35mhVcEB2BFcy1yUiGrt46QaT5ZVMxe9qqxfDgC4AGJeXtcx6e4FmqHLsUonVQCh7mQPF
	 1gU0jnbOHprHzJDdHh2Xvpmaf/iSVuOr12UOTNsjxaAEq15Yq08GNzkcSBT+I22fdaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T8BBZFAs;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 141F4606A683
	for <kvmarm@lists.linux.dev>; Tue, 29 Dec 2026 11:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 141F4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T8BBZFAs
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso3702700f8f.2
        for <kvmarm@lists.linux.dev>; Tue, 29 Dec 2026 03:23:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798543403; x=1799148203; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mK1BJEjZHeJhfjidQPX51/cP04mL/MgCS2As9wHuJDA=;
        b=T8BBZFAsINa1FtGRIrVP/Lg0UcVUA4hsxEQJ7djouHszh/nBREQhlxUhfBCY4X0K0Z
         jvjVqdh2NnYqx1GJkFC93ViLWFG6fwKWIKtw4cLmTkas3uy6BlBlmiAxU+VzERxnuSMv
         hHmbBEje6jaVWPiir1FKuHUPM12jTFca/wRJ6B9qHq0OiPGfOsJVCPsPcFNzHOqWb9Gf
         A34LiowxLPafkqvRnbfOJsawJ1FKgBflBv+/tJukAbLWUg+/gZdCMECFKuH3XnsvrJrJ
         Qtu9awhHOCWVt8wEUiKV3CDnsUj/DitLheE7t/1h96oPRhhm0z4FsXyGiIvPVx5gcVlS
         UOZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798543403; x=1799148203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mK1BJEjZHeJhfjidQPX51/cP04mL/MgCS2As9wHuJDA=;
        b=xP9JeYMWQkbrglYEPLViwLDqvjJX4MzFgM3yWA1Arajx9QLr+uH16+FBFQSZxqUGip
         /BZbebPQyv6jD8bV3fyGYijpOsCQ29D6GXFOLocgVefynYmEs5HWQkwX7hXlBGc4sThU
         E+S4SBbFD5bDwrhJUB/SSgiSOmWcgI/6lN9UJPEeSZaWPhOju/Cp0yUFWM42dx11yxzu
         DXK5BQlIHYvZ0eSzy4SxmavbRMakE3+Y8RXzye0Mou0XTUVj9pnNQ1d7Fay6sZLfHTMn
         SQtJFXX2LpQHRVnTVLc3eGgwMiGc/BpIPSyUXGSiIRpkIyy50iSjXAgNSten8tcdTWZe
         6vlQ==
X-Forwarded-Encrypted: i=1; AL+hErH9loo+jAwp90Fc6al7/OKyyliBVfDZ4Lc3/MUpS4uIN2O0sa6xrVNLzOtFdb5jioUPKqV8Nw8=@lists.linux.dev
X-Gm-Message-State: AB4q+uFsMb86eeDXks9o2ksgNKJ1pLjd+HYDNlXWI7qB91Ps/R8ok+ZB
	mKhL2FixAR42HiDXL41/mHHvJacfN2VtWDzgMMFDCr7/xB8s0YBo10GN
X-Gm-Gg: AZFdTZchlGkZ9v6qW7sLITugrx4rGInEG0XRdNADFsUu349WiciDchPMk37wZV5duTU
	fJZ/Y7vVgbu7zKKBjZAUsDUi+K8JBsF16jy/1BOBoXw/x3rdjtVsS+eLUMHTw/V9CtYY1Difln/
	j6uGmPTsOlPNolLHX/KHxiMl+cp9rXYswI+ncbt8dVaaTFsZf0UtRyyggu6te20wu59PjwG7Gfw
	AUaQZfgvVvNMIODfzjEsoyCNe1ZaMd0FnxtPg8uFa6fQbF04tRK//7iUNOjhnIlsY5hypcqH2jK
	OhqxEKJYWf9dRKtqrspUSsBoeT2IWYkwR5P6xu23F8ssLHB9DeQ7XXnWz+cR99TiRZpfvpK3svP
	Dhr3fj23q+PQ/CsSAjVCUYvTN/ZWNM6ywf5tqFMms7pwpZyHGUUyGxH6EG7R7A2hC5Mh2xi7Pr1
	i8hQsCZAhDkbVEURK8CmIxIb3Qqcdz15J0C+B9QCci/HGIfZ+1KY0CeoPQPi5vdeP+HFcytw8c0
	ACvjAagB5Iow2gw7fS9f/5Wf4GwlVwK5HqShGaZfvt8U/riLx8v35Y8SCXIWsNrA+2M49DUIF+y
	ZqV6pZPmQiORFEQDXWCplOWrJMzZjoU0Keah8Y4TTaSwV5usxjKlsLCU4EDEVvEhNiMXnlhGNd3
	hT4OQ4RI0zCNUlg==
X-Received: by 2002:a05:6000:25c7:b0:4f1:61be:3931 with SMTP id ffacd0b85a97d-4f161be53cbmr14729184f8f.34.1798543403074;
        Tue, 29 Dec 2026 03:23:23 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.57.171])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm11330416f8f.22.2026.12.29.03.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:23:22 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Joey Gouly <joey.gouly@arm.com>,
	Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Quentin Perret <qperret@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	D Scott Phillips <scott@os.amperecomputing.com>,
	Zaid Alali <zaidal@os.amperecomputing.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sean Christopherson <seanjc@google.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v2 1/5] KVM: arm64: timer: Make the cycles to ns conversion overflow safe
Date: Tue, 29 Dec 2026 16:23:14 +0500
Message-ID: <20261229112314.369596-1-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <87jyksmpdf.wl-maz@kernel.org>
References: <87jyksmpdf.wl-maz@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> What do "early" and "late" mean here?

Relative to the deadline of the guest timer. The host hrtimer is armed
for the ns returned by kvm_counter_compute_delta(). If that is shorter
than the time really left, the hrtimer expires before the guest's
deadline: early. If it is longer, the deadline is missed: late. A
wrapped result can only be shorter than the real one, so the hrtimer
can be early but never late, and kvm_hrtimer_expire() and
kvm_bg_timer_expire() already deal with early by checking the deadline
again and rearming the timer.

> The wrap period of the 1GHz counter is in *years*, as per the
> architecture. How do you end-up with a 31 bit counter?

Sorry, here I did not mean the counter. The 36.7 minutes is the wrap
of the 64-bit product: (cycles * mult) in cyclecounter_cyc2ns(), not
the counter.

At 1GHz, clocks_calc_mult_shift() gives mult = 2^23 and shift = 23,
so cyc2ns() computes (cycles * 2^23) >> 23. The product reaches 2^64
at cycles = 2^41, which is 2^41 ns at 1ns per cycle (~36.7 minutes).
Any deadline further away than that wraps, not only an all-ones CVAL.

> Not sure I get what you mean here. A timer that is sometimes wrong is
> always wrong, so if you think anything needs fixing, please say so.

The bug is that kvm_counter_compute_delta() can return 0 for a timer
that has not expired, because the 64-bit product in cyc2ns() wraps for
a deadline more than ~36.7 minutes away (at 1GHz). 0 is taken for
"expired" by:

- kvm_hrtimer_expire(), which then calls
  kvm_timer_update_irq(vcpu, true, ctx) without looking at
  kvm_timer_pending();
- read_timer_ctl(), which then sets ISTATUS, so the guest sees
  ISTATUS=1 on an unexpired timer;
- kvm_bg_timer_expire() and WFIT, which only wake the vCPU (harmless).

At 1GHz, with an all-ones CVAL, the result is 0 when the counter is
2^41 - 1 (and every 2^41 ticks after that), i.e. for one tick every 36.7
minutes. Any evaluation that lands on it gets it wrong. That is about 1
in 2^41 for an evaluation at a random time. I dismissed it previously,
based on these odds of occurrence.

But the hrtimer recheck is not at a random time. The hrtimer is armed
for the wrapped value, so it fires when a multiple of 2^41 ticks is
left, which is exactly where the result is 0. For example, with
2 * 2^41 + 1000 ticks left, cyc2ns() returns 1000; after 1000 ns there
are 2 * 2^41 ticks left, and the recheck gives 0.

What decides it is the distance left at the recheck, 2 * 2^41 + delta.
A late hrtimer (delta < 0, the usual case) gives just under a period.
The result is 0 only if delta is less than one tick after that point.
That is rare, but much likelier than 1 in 2^41.

This can be fixed with the smallest change that restores the contract
of the function (0 only for an expired timer), such as by the following
diff:

@@ -251,7 +251,13 @@ static u64 kvm_counter_compute_delta(struct arch_timer_context *timer_ctx,
 					 val - now,
 					 timecounter->mask,
 					 &timer_ctx->ns_frac);
-		return ns;
+
+		/*
+		 * 0 means expired. The conversion wraps for a far away
+		 * deadline, which only makes the result too short: the
+		 * callers check again. It must not make it 0.
+		 */
+		return max_t(u64, ns, 1);
 	}
 
 	return 0;

Regards,
Haseeb
